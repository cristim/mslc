// Structured bindings ([dcl.struct.bind]). "auto [a, b] = e;" declares one hidden local, a copy of e or a reference
// to it, and each name is then a reference local to a member or an element of that.
#include "sema/emitter.h"

namespace mslc {

namespace {

ExpressionPtr nameOf(const std::string& whole, size_t line) {
	auto name = std::make_unique<Expression>();
	name->kind = ExpressionKind::Identifier;
	name->line = line;
	name->name = whole;
	return name;
}

ExpressionPtr elementOf(ExpressionPtr array, uint32_t index) {
	auto literal = std::make_unique<Expression>();
	literal->kind = ExpressionKind::IntLiteral;
	literal->line = array->line;
	literal->intValue = index;
	auto element = std::make_unique<Expression>();
	element->kind = ExpressionKind::Index;
	element->line = array->line;
	element->left = std::move(array);
	element->arguments.push_back(std::move(literal));
	return element;
}

// "{ a[0], a[1] }", nested for each further dimension: the value of a copy of the C array "whole".
ExpressionPtr elementList(const Type& type, const std::function<ExpressionPtr()>& whole, size_t line) {
	auto list = std::make_unique<Expression>();
	list->kind = ExpressionKind::InitList;
	list->line = line;
	for (uint32_t i = 0; i < *type.arrayLength; ++i) {
		const auto element = [&] { return elementOf(whole(), i); };
		Type inner = type;
		inner.dropOuterDimension();
		InitializerElement entry;
		entry.value = inner.arrayLength ? elementList(inner, element, line) : element();
		list->elements.push_back(std::move(entry));
	}
	return list;
}

}

Id Emitter::emitArrayAddress(const Expression& place) {
	Id elementType = InvalidId;
	if (place.kind == ExpressionKind::Member) {
		return emitMemberAddress(place, elementType, true);
	}
	if (place.kind != ExpressionKind::Index || place.arguments.size() != 1) {
		return emitPlaceAddress(place);
	}
	const Id array = emitArrayAddress(*place.left);
	elementType = _types.arrayElement(valueTypeAt(array));
	const auto storageClass = _types.storageClassOf(_builder.typeOf(array));
	if (elementType == InvalidId || !storageClass) {
		throw CompileError("cannot determine what array this element is of");
	}
	return _builder.emitTyped(spirv::OpAccessChain, _types.pointer(*storageClass, elementType),
		{ array, stepIndex(*place.arguments.front(), "array element") });
}

void Emitter::emitBindingDeclaration(const VariableDeclaration& declaration, bool storageOnly) {
	const std::string quoted = "the structured binding \"" + declaration.name + "\"";
	const Expression& initializer = *declaration.initializer;
	if (storageOnly) {
		throw CompileError(quoted + " is declared where its initialiser is not evaluated, which is not lowered");
	}
	if (initializer.kind == ExpressionKind::InitList && !initializer.constructType) {
		throw CompileError(quoted + " needs an expression to take apart, not a braced list");
	}
	std::set<std::string> used;
	collectIdentifiers(initializer, used, false);
	for (const std::string& name: declaration.bindings) {
		if (used.count(name)) {
			throw CompileError("\"" + name + "\" is a name of " + quoted + " and cannot appear in its initialiser");
		}
	}

	const ExpressionKind kind = initializer.kind;
	const bool temporary = (kind != ExpressionKind::Identifier && kind != ExpressionKind::Member
		&& kind != ExpressionKind::Index && kind != ExpressionKind::Conditional && kind != ExpressionKind::Assign
		&& kind != ExpressionKind::Comma) || isTemporaryPart(initializer);
	bool reference = declaration.isReference;
	if (reference && temporary) {
		if (!declaration.type.isConst && !declaration.isForwarding) {
			throw CompileError(quoted + " is declared with auto& and cannot bind to a temporary; write auto, "
				"const auto& or auto&&");
		}
		reference = false;
	}
	// A constant of the program has no storage to refer to, and a const reference to it reads as a copy does.
	if (reference && declaration.type.isConst && kind == ExpressionKind::Identifier && !findBinding(initializer)) {
		reference = false;
	}

	const std::optional<Type> written = loweredExpressionType(initializer);
	if (written && written->isPointer && !written->arrayLength) {
		throw CompileError(quoted + " cannot take a pointer apart; dereference it");
	}
	const bool cArray = written && written->arrayLength && !written->isStdArray && !written->isPointer;
	Type array;
	if (written && written->arrayLength) {
		array = *written;
		array.isConst = array.isConst || declaration.type.isConst;
		array.addressSpace = declaration.type.addressSpace;
	}

	std::string holder = declaration.name;
	if (reference) {
		emitReferenceDeclaration(declaration, written && written->arrayLength ? &array : nullptr);
	} else if (cArray) {
		if (temporary) {
			throw CompileError(quoted + " copies an array member of a temporary, which is not lowered; keep the "
				"temporary in a local first");
		}
		emitReferenceDeclaration(declaration, &array, true);
		VariableDeclaration copy;
		copy.name = declaration.name + " copy";
		copy.type = array;
		copy.type.addressSpace = AddressSpace::None;
		copy.initializer = elementList(array, [&] { return nameOf(declaration.name, initializer.line); },
			initializer.line);
		emitValueDeclaration(copy, copy.type, InvalidId, false);
		holder = copy.name;
	} else {
		if (declaration.type.addressSpace == AddressSpace::Threadgroup) {
			throw CompileError(quoted + " cannot be a threadgroup variable");
		}
		const Id value = emitExpression(initializer);
		Type type = array;
		if (!type.arrayLength) {
			type = deduceAutoType(declaration.type, _builder.typeOf(value), declaration.name);
		}
		type.addressSpace = AddressSpace::None;
		if (!type.namedType.empty()) {
			rejectAtomicStructCopy(type, quoted);
			if (resourceStructOf(type)) {
				throw CompileError(quoted + " cannot take a struct of textures and samplers apart; name its members");
			}
		}
		const Id typeId = declaredTypeOf(type);
		const Id variable = _builder.emitDeclTyped(spirv::OpVariable,
			_types.pointer(spirv::StorageClass::Function, typeId),
			{ static_cast<uint32_t>(spirv::StorageClass::Function) });
		_builder.emit(spirv::OpStore, { variable, convertImplicit(value, typeId) });
		bindLocal(holder, variable, typeId, type, spirv::StorageClass::Function);
	}

	const Binding* held = findResourceBinding(holder, false);
	if (!held || held->resourceStruct) {
		throw CompileError(quoted + " cannot take a struct of textures and samplers apart; name its members");
	}
	const Type whole = held->pointeeMsl;
	const bool readOnly = held->readOnly;

	const StructDecl* decl = nullptr;
	size_t count = 0;
	if (whole.arrayLength && !whole.isPointer) {
		count = *whole.arrayLength;
	} else {
		decl = whole.isPointer || whole.namedType.empty() ? nullptr : _unit.findStruct(whole.namedType);
		if (!decl) {
			throw CompileError(quoted + " can only take apart an array or a struct, not "
				+ (whole.isMatrix() ? "a matrix" : whole.isVector() ? "a vector" : "this type"));
		}
		if (decl->unionCount != 0) {
			throw CompileError(quoted + " cannot take apart \"" + decl->name + "\", which has an anonymous union");
		}
		for (const StructField& field: decl->fields) {
			if (field.type.resource != ResourceKind::None || field.type.isPointer) {
				throw CompileError(quoted + " cannot take apart \"" + decl->name + "\", whose member \"" + field.name
					+ "\" is a pointer, a texture or a sampler");
			}
		}
		count = decl->fields.size();
	}
	if (count != declaration.bindings.size()) {
		throw CompileError(quoted + " has " + std::to_string(declaration.bindings.size()) + " names, but what it "
			"takes apart has " + std::to_string(count) + (decl ? " members" : " elements"));
	}

	for (size_t i = 0; i < count; ++i) {
		VariableDeclaration part;
		part.name = declaration.bindings[i];
		part.isReference = true;
		if (decl) {
			part.type = decl->fields[i].type;
			auto member = std::make_unique<Expression>();
			member->kind = ExpressionKind::Member;
			member->line = initializer.line;
			member->memberName = decl->fields[i].name;
			member->left = nameOf(holder, initializer.line);
			part.initializer = std::move(member);
		} else {
			part.type = whole;
			part.type.dropOuterDimension();
			part.initializer = elementOf(nameOf(holder, initializer.line), static_cast<uint32_t>(i));
		}
		part.type.isConst = part.type.isConst || readOnly;
		const Type type = part.type;
		emitReferenceDeclaration(part, &type);
	}
}

} // namespace mslc
