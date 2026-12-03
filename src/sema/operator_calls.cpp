#include "sema/emitter.h"

namespace mslc {

Emitter::OperatorCall::~OperatorCall() {
	// The operands belong to the expression this call stands for.
	for (ExpressionPtr& argument: call->arguments) {
		argument.release();
	}
	if (call->left && call->left->kind == ExpressionKind::Member) {
		call->left->left.release();
	}
}

// The spelling after "operator" of a binary operator that struct operands can overload; empty for the rest.
static const char* overloadableSpelling(BinaryOperator op) {
	switch (op) {
		case BinaryOperator::Add: return "+";
		case BinaryOperator::Subtract: return "-";
		case BinaryOperator::Multiply: return "*";
		case BinaryOperator::Divide: return "/";
		case BinaryOperator::Modulo: return "%";
		case BinaryOperator::BitAnd: return "&";
		case BinaryOperator::BitOr: return "|";
		case BinaryOperator::BitXor: return "^";
		case BinaryOperator::ShiftLeft: return "<<";
		case BinaryOperator::ShiftRight: return ">>";
		case BinaryOperator::Less: return "<";
		case BinaryOperator::LessEqual: return "<=";
		case BinaryOperator::Greater: return ">";
		case BinaryOperator::GreaterEqual: return ">=";
		case BinaryOperator::Equal: return "==";
		case BinaryOperator::NotEqual: return "!=";
		case BinaryOperator::LogicalAnd:
		case BinaryOperator::LogicalOr: break;
	}
	return "";
}

// The struct an operand is a value of: structOf, except that a buffer or helper parameter that is a pointer to
// a struct is not one, so pointer arithmetic on it keeps its own lowering.
const StructDecl* Emitter::structValueOf(const Expression& operand) {
	const StructDecl* decl = structOf(operand);
	if (decl && operand.kind == ExpressionKind::Identifier) {
		const auto& table = operand.fileScope ? _fileScopeBound : _bindings;
		const auto bound = table.find(operand.name);
		if (bound != table.end() && (bound->second.isBuffer || bound->second.elementPointer)) {
			return nullptr;
		}
	}
	return decl;
}

// The name an operator function of a unary expression has ("operator unary-"), empty for a step, which is not lowered.
static std::string unaryName(UnaryOperator op) {
	switch (op) {
		case UnaryOperator::Negate: return "operator unary-";
		case UnaryOperator::Plus: return "operator unary+";
		case UnaryOperator::Not: return "operator unary!";
		case UnaryOperator::BitNot: return "operator unary~";
		default: return "";
	}
}

// A unary or binary expression with a struct operand is a call to the operator function of that spelling: the left
// operand's member when its struct has one, else a free function found by argument-dependent lookup. The call
// is built once per expression and borrows the operands, so everything that reads a call (overloads, receivers,
// reference arguments) reads this. Null when no operand is a struct.
const Expression* Emitter::operatorCall(const Expression& expression) {
	const bool unary = expression.kind == ExpressionKind::Unary;
	if (unary ? unaryName(expression.unaryOperator).empty()
			: expression.kind != ExpressionKind::Binary || !*overloadableSpelling(expression.binaryOperator)) {
		return nullptr;
	}
	if (const auto cached = _operatorCalls.find(&expression); cached != _operatorCalls.end()) {
		return cached->second->call.get();
	}
	// Reading an operand's struct can look into calls, so a unit with no operator function never does.
	if (!_declaresOperators) {
		_declaresOperators = std::any_of(_unit.helpers.begin(), _unit.helpers.end(), [](const FunctionDecl& helper) {
			const size_t tail = helper.name.rfind("::");
			const size_t first = tail == std::string::npos ? 0 : tail + 2;
			return helper.name.compare(first, 8, "operator") == 0 && helper.name.compare(first, 10, "operator[]") != 0;
		});
	}
	if (!*_declaresOperators) {
		return nullptr;
	}
	const StructDecl* owner = structValueOf(*expression.left);
	if (!owner && (unary || !structValueOf(*expression.right))) {
		return nullptr;
	}
	const std::string name = unary ? unaryName(expression.unaryOperator)
		: std::string("operator") + overloadableSpelling(expression.binaryOperator);
	const bool member = owner && _helpers.count(owner->name + "::" + name);

	auto built = std::make_unique<OperatorCall>();
	built->call = std::make_unique<Expression>();
	Expression& call = *built->call;
	call.kind = ExpressionKind::Call;
	call.line = expression.line;
	call.left = std::make_unique<Expression>();
	call.left->line = expression.line;
	if (member) {
		call.left->kind = ExpressionKind::Member;
		call.left->memberName = name;
		call.left->left.reset(expression.left.get());
	} else {
		call.left->kind = ExpressionKind::Identifier;
		call.left->name = name;
		call.left->unqualifiedCall = true;
		call.arguments.emplace_back(expression.left.get());
	}
	if (!unary) {
		call.arguments.emplace_back(expression.right.get());
	}
	if (!member) {
		// The names argument-dependent lookup adds, so the call is read like any other by what only knows names.
		call.left->overloadNames = namesOfCall(call);
		const bool declared = std::any_of(call.left->overloadNames.begin(), call.left->overloadNames.end(),
			[&](const std::string& found) { return !helpersNamed(found).empty() || !templatesNamed(found).empty(); });
		if (!declared) {
			throw CompileError(std::string("invalid operands to ") + (unary ? "unary" : "binary") + " expression: no "
			+ name + " for a struct operand");
		}
	}
	_operatorCallNodes.insert(built->call.get());
	return _operatorCalls.emplace(&expression, std::move(built)).first->second->call.get();
}


// The checks the by-name walkers make for a call, made for the function an operator call selected: the walkers
// never see an operator, and an overload the call does not choose is not their business.
void Emitter::checkOperatorCallee(const Expression& call, const HelperFunction& helper) {
	if (!_operatorCallNodes.count(&call) || call.left->kind != ExpressionKind::Identifier) {
		return;
	}
	if (!helper.definition->body) {
		throw CompileError("\"" + helper.definition->name + "\" is declared but never defined"
			+ (_options.linkageObject ? "; importing an operator is not lowered" : ""));
	}
	if (!isInstance(_helper) && helper.firstOrder > callerOrder()) {
		throw CompileError("invalid operands to expression: \"" + helper.definition->name
			+ "\" is declared below this use");
	}
}

// What a free operator call returns, for what has to know it before the operands are emitted. Overload
// resolution needs the operands' types, so every overload that could be chosen, by parameter count and struct
// operands, has to return the same struct; otherwise the call is refused rather than guessed.
const Type* Emitter::operatorReturnType(const Expression& call) {
	const Type* returned = nullptr;
	for (const std::string& name: call.left->overloadNames) {
		for (const HelperFunction* helper: helpersNamed(name)) {
			const FunctionDecl& definition = *helper->definition;
			bool fits = definition.parameters.size() == call.arguments.size();
			for (size_t i = 0; fits && i < call.arguments.size(); ++i) {
				const StructDecl* operand = structValueOf(*call.arguments[i]);
				fits = !operand || (definition.parameters[i].type.namedType == operand->name
					&& !definition.parameters[i].type.isPointer);
			}
			if (!fits) {
				continue;
			}
			if (returnTypeOf(definition).isAuto || (returned && returned->namedType != returnTypeOf(definition).namedType)) {
				throw CompileError("the overloads of \"" + definition.name + "\" that this call could choose differ in "
					"the struct they return, which is known only once the operands are emitted; assign the result "
					"to a variable first");
			}
			returned = &returnTypeOf(definition);
		}
	}
	return returned && !returned->isPointer && !returned->arrayLength ? returned : nullptr;
}

} // namespace mslc
