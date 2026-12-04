#include "sema/emitter.h"

namespace mslc {

namespace {

ExpressionPtr makeNode(ExpressionKind kind, size_t line) {
	auto node = std::make_unique<Expression>();
	node->kind = kind;
	node->line = line;
	return node;
}

ExpressionPtr makeIdentifier(const std::string& name, size_t line) {
	auto node = makeNode(ExpressionKind::Identifier, line);
	node->name = name;
	return node;
}

ExpressionPtr makeLiteral(uint64_t value, size_t line) {
	auto node = makeNode(ExpressionKind::IntLiteral, line);
	node->intValue = value;
	return node;
}

void setHeight(Expression& node) {
	uint32_t tallest = 0;
	if (node.left) tallest = std::max(tallest, node.left->height);
	if (node.right) tallest = std::max(tallest, node.right->height);
	for (const ExpressionPtr& argument: node.arguments) tallest = std::max(tallest, argument->height);
	for (const InitializerElement& element: node.elements) tallest = std::max(tallest, element.value->height);
	node.height = tallest + 1;
}

ExpressionPtr makeBinary(BinaryOperator op, ExpressionPtr left, ExpressionPtr right, size_t line) {
	auto node = makeNode(ExpressionKind::Binary, line);
	node->binaryOperator = op;
	node->left = std::move(left);
	node->right = std::move(right);
	setHeight(*node);
	return node;
}

// base[offset]: the element a pointer local points at, written as the array access the array paths lower.
ExpressionPtr makeElement(const std::string& base, ExpressionPtr offset, size_t line) {
	auto node = makeNode(ExpressionKind::Index, line);
	node->left = makeIdentifier(base, line);
	node->arguments.push_back(std::move(offset));
	setHeight(*node);
	return node;
}

} // namespace

// A one-dimensional thread local array: the base a thread pointer local can point into.
bool Emitter::isPointerBaseArray(const Binding& binding) const {
	return binding.pointerBase.empty() && binding.isPointer && !binding.isBuffer
		&& binding.bufferPointeeType == InvalidId && binding.storageClass == spirv::StorageClass::Function
		&& binding.pointeeMsl.arrayRank() == 1 && !binding.pointeeMsl.isStdArray && !binding.pointeeMsl.isAtomic;
}

const Binding* Emitter::arrayPointerBinding(const Expression& expression) const {
	switch (expression.kind) {
		case ExpressionKind::Identifier: {
			if (expression.fileScope) return nullptr;
			const auto found = _bindings.find(expression.name);
			if (found == _bindings.end()) return nullptr;
			if (!found->second.pointerBase.empty() || isPointerBaseArray(found->second)) {
				return &found->second;
			}
			return nullptr;
		}
		case ExpressionKind::Binary:
			if (expression.binaryOperator != BinaryOperator::Add
				&& expression.binaryOperator != BinaryOperator::Subtract) {
				return nullptr;
			}
			if (const Binding* left = expression.left ? arrayPointerBinding(*expression.left) : nullptr) {
				return left;
			}
			return expression.binaryOperator == BinaryOperator::Add && expression.right
				? arrayPointerBinding(*expression.right) : nullptr;
		default:
			return nullptr;
	}
}

bool Emitter::mentionsArrayPointer(const Expression& expression) const {
	if (expression.kind == ExpressionKind::Identifier && !expression.fileScope) {
		const auto found = _bindings.find(expression.name);
		return found != _bindings.end() && !found->second.pointerBase.empty();
	}
	if (expression.left && mentionsArrayPointer(*expression.left)) return true;
	if (expression.right && mentionsArrayPointer(*expression.right)) return true;
	for (const ExpressionPtr& arg: expression.arguments) if (mentionsArrayPointer(*arg)) return true;
	for (const InitializerElement& el: expression.elements) if (mentionsArrayPointer(*el.value)) return true;
	return false;
}

// The pointer an expression is, as the array it points into and the element offset: a pointer local,
// an array (when allowArray: it decays), p + n, n + p, or p - n. Not a pointer: nullopt.
std::optional<Emitter::ArrayPointerValue> Emitter::arrayPointerValue(const Expression& expression,
	bool allowArray) {
	const size_t line = expression.line;
	switch (expression.kind) {
		case ExpressionKind::Identifier: {
			if (expression.fileScope) return std::nullopt;
			const auto found = _bindings.find(expression.name);
			if (found == _bindings.end()) return std::nullopt;
			const Binding& binding = found->second;
			if (!binding.pointerBase.empty()) {
				return ArrayPointerValue { binding.pointerBase, makeIdentifier(binding.pointerOffset, line),
					binding.readOnly };
			}
			if (allowArray && isPointerBaseArray(binding)) {
				return ArrayPointerValue { expression.name, makeLiteral(0, line), binding.readOnly };
			}
			return std::nullopt;
		}
		case ExpressionKind::Binary: {
			if (expression.binaryOperator != BinaryOperator::Add
				&& expression.binaryOperator != BinaryOperator::Subtract) {
				return std::nullopt;
			}
			auto left = arrayPointerValue(*expression.left, true);
			auto right = arrayPointerValue(*expression.right, true);
			if (left && !right) {
				left->offset = makeBinary(expression.binaryOperator, std::move(left->offset),
					rewriteArrayPointers(*expression.right, false), line);
				return left;
			}
			if (right && !left && expression.binaryOperator == BinaryOperator::Add) {
				right->offset = makeBinary(BinaryOperator::Add, rewriteArrayPointers(*expression.left, false),
					std::move(right->offset), line);
				return right;
			}
			return std::nullopt;
		}
		default:
			return std::nullopt;
	}
}

// A store through a pointer to const is refused where the pointer is.
void Emitter::requireStorableThroughPointer(const Expression& target) {
	for (const Expression* cur = &target;
		cur->kind == ExpressionKind::Index || cur->kind == ExpressionKind::Member;
		cur = cur->left.get()) {
		if (cur->kind == ExpressionKind::Index || cur->isArrow) {
			if (const auto pointer = arrayPointerValue(*cur->left, false)) {
				if (pointer->readOnly) throw CompileError("cannot assign through a pointer to const");
				return;
			}
		}
	}
}

// A copy of the expression with each use of an array pointer local replaced by the array access it stands
// for: p[i] and *p are base[off + i] and base[off], and p->m is base[off].m.
ExpressionPtr Emitter::rewriteArrayPointers(const Expression& expression, bool) {
	const size_t line = expression.line;
	switch (expression.kind) {
		case ExpressionKind::Identifier:
			if (!expression.fileScope) {
				const auto found = _bindings.find(expression.name);
				if (found != _bindings.end() && !found->second.pointerBase.empty()) {
					throw CompileError("the pointer \"" + expression.name + "\" is used as a value, which is not "
						"lowered: a thread or threadgroup pointer local can be indexed and dereferenced, "
						"but not passed, returned, stored or reassigned yet");
				}
			}
			break;
		case ExpressionKind::Index:
			if (auto pointer = arrayPointerValue(*expression.left, false)) {
				if (expression.arguments.size() != 1) {
					throw CompileError("expected exactly one index, found "
						+ std::to_string(expression.arguments.size()));
				}
				const Expression& at = *expression.arguments[0];
				ExpressionPtr offset = expression.isDereference && at.kind == ExpressionKind::IntLiteral
					&& at.intValue == 0 ? std::move(pointer->offset)
					: makeBinary(BinaryOperator::Add, std::move(pointer->offset), rewriteArrayPointers(at, false), line);
				return makeElement(pointer->base, std::move(offset), line);
			}
			break;
		case ExpressionKind::Member:
			if (expression.isArrow) {
				if (auto pointer = arrayPointerValue(*expression.left, false)) {
					auto member = makeNode(ExpressionKind::Member, line);
					member->memberName = expression.memberName;
					member->left = makeElement(pointer->base, std::move(pointer->offset), line);
					setHeight(*member);
					return member;
				}
			}
			break;
		case ExpressionKind::Assign:
			requireStorableThroughPointer(*expression.left);
			break;
		case ExpressionKind::Unary:
			if (isStep(expression.unaryOperator)) requireStorableThroughPointer(*expression.left);
			break;
		default:
			break;
	}
	ExpressionPtr copy = cloneExpression(expression);
	if (expression.left) copy->left = rewriteArrayPointers(*expression.left, false);
	if (expression.right) copy->right = rewriteArrayPointers(*expression.right, false);
	for (size_t i = 0; i < expression.arguments.size(); ++i)
		copy->arguments[i] = rewriteArrayPointers(*expression.arguments[i], false);
	for (size_t i = 0; i < expression.elements.size(); ++i)
		copy->elements[i].value = rewriteArrayPointers(*expression.elements[i].value, false);
	setHeight(*copy);
	return copy;
}

const Expression* Emitter::lowerArrayPointers(const Expression& expression, bool discarded) {
	if (_arrayPointerLocals == 0 || !mentionsArrayPointer(expression)) return nullptr;
	_loweredPointerExpressions.push_back(rewriteArrayPointers(expression, discarded));
	return _loweredPointerExpressions.back().get();
}

// A thread pointer local into a local array. Vulkan cannot keep a Function pointer in a variable, so the
// pointer is two compile-time facts: the array it points into, fixed here, and an int offset variable.
void Emitter::declareArrayPointerLocal(const VariableDeclaration& declaration, const Type& declared) {
	const std::string quoted = "\"" + declaration.name + "\"";
	if (declared.arrayLength || !declared.innerArrayLengths.empty()) {
		throw CompileError("an array of pointers (" + quoted + ") is not lowered yet");
	}
	if (!declaration.initializer) {
		throw CompileError("the pointer " + quoted + " has no initialiser: a thread or threadgroup pointer "
			"local names its array where it is declared, so it is lowered with one (a, a + n)");
	}
	auto value = arrayPointerValue(*declaration.initializer, true);
	if (!value) {
		throw CompileError("the initialiser of the pointer " + quoted + " is not a pointer into an array in the "
			"function's own storage (a, a + n, or another such pointer local); that is not lowered");
	}
	const Binding array = _bindings.at(value->base);
	if (declared.addressSpace != AddressSpace::None && declared.addressSpace != AddressSpace::Thread) {
		throw CompileError("the pointer " + quoted + " is in the " + addressSpaceName(declared.addressSpace)
			+ " address space, but points into thread memory, and Metal does not convert between address spaces");
	}
	Type element = array.pointeeMsl;
	element.dropOuterDimension();
	if (!declared.isAuto) {
		const auto plain = [](Type t) {
			t.isConst = t.isPointer = t.isPointerConst = false;
			t.addressSpace = AddressSpace::None;
			if (!t.enumName.empty()) {
				t.namedType = t.enumName;
			}
			return typeName(t);
		};
		if (plain(declared) != plain(element)) {
			throw CompileError("the pointer " + quoted + " points at " + plain(declared) + ", and the array it is "
				"given holds " + plain(element));
		}
		if (value->readOnly && !declared.isConst) {
			throw CompileError(array.readOnly
				? "the pointer " + quoted + " is to non-const, but is given a const array"
				: "cannot initialize a pointer to non-const (" + quoted + ") from a pointer to const");
		}
	}
	const bool readOnly = declared.isAuto ? value->readOnly : declared.isConst;
	if (value->base.front() != '<' || (readOnly && !array.readOnly)) {
		const std::string alias = std::string(readOnly ? "<const array " : "<array ")
			+ std::to_string(_arrayPointerLocals) + " of " + value->base + ">";
		Binding aliasBinding = array;
		aliasBinding.readOnly = readOnly;
		aliasBinding.pointeeMsl.isConst = aliasBinding.pointeeMsl.isConst || readOnly;
		_bindings[alias] = aliasBinding;
		value->base = alias;
	}
	Type intType;
	intType.scalar = ScalarKind::Int;
	const Id intId = _types.scalar(ScalarKind::Int);
	const Id offsetVar = _builder.emitDeclTyped(spirv::OpVariable,
		_types.pointer(spirv::StorageClass::Function, intId),
		{ static_cast<uint32_t>(spirv::StorageClass::Function) });
	const std::string offsetName = "<offset " + std::to_string(_arrayPointerLocals) + " of " + declaration.name + ">";
	const Id initial = convertImplicit(emitExpression(*value->offset), intId);
	bindLocal(offsetName, offsetVar, intId, intType);
	_builder.emit(spirv::OpStore, { offsetVar, initial });

	Binding bound;
	bound.pointerBase = value->base;
	bound.pointerOffset = offsetName;
	bound.readOnly = readOnly;
	bound.pointerConst = declared.isPointerConst;
	bound.pointeeMsl = element;
	bound.pointeeMsl.isPointer = true;
	bound.pointeeMsl.isConst = bound.readOnly;
	_bindings[declaration.name] = bound;
	++_arrayPointerLocals;
}

} // namespace mslc
