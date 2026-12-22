#include "sema/emitter.h"

namespace mslc {

namespace {

void collectReceivers(const Expression& expression, std::set<std::string>& names);

void collectReceivers(const Statement& statement, std::set<std::string>& names) {
	for (const Expression* expression: { statement.expression.get(), statement.forCondition.get(),
		statement.forIncrement.get(), statement.whileCondition.get() }) {
		if (expression) collectReceivers(*expression, names);
	}
	for (const std::optional<VariableDeclaration>* declaration: { &statement.declaration, &statement.forInitializer }) {
		if (*declaration && (*declaration)->initializer) collectReceivers(*(*declaration)->initializer, names);
	}
	for (const StatementPtr& child: statement.children) collectReceivers(*child, names);
	for (const Statement* nested: { statement.thenBranch.get(), statement.elseBranch.get(),
		statement.forBody.get(), statement.whileBody.get() }) {
		if (nested) collectReceivers(*nested, names);
	}
	for (const SwitchCase& kase: statement.switchCases) {
		if (kase.value) collectReceivers(*kase.value, names);
		for (const StatementPtr& child: kase.body) collectReceivers(*child, names);
	}
	for (const StatementPtr& child: statement.switchPreamble) collectReceivers(*child, names);
}

void collectReceivers(const Expression& expression, std::set<std::string>& names) {
	if (expression.kind == ExpressionKind::Call && expression.left && expression.left->kind == ExpressionKind::Member
		&& expression.left->memberName.rfind("atomic_", 0) == 0 && expression.left->left) {
		// t.atomic_...() and, for an array of textures, t[i].atomic_...().
		const Expression* receiver = expression.left->left.get();
		if (receiver->kind == ExpressionKind::Index && receiver->left) {
			receiver = receiver->left.get();
		}
		if (receiver->kind == ExpressionKind::Identifier) {
			names.insert(receiver->name);
		}
	}
	for (const Expression* child: { expression.left.get(), expression.right.get() }) {
		if (child) collectReceivers(*child, names);
	}
	for (const ExpressionPtr& argument: expression.arguments) collectReceivers(*argument, names);
	for (const InitializerElement& element: expression.elements) collectReceivers(*element.value, names);
}

enum class AtomicOp { Fetch, Exchange, CompareExchange, Load, Store };

struct TextureAtomic {
	const char* method;
	AtomicOp kind;
	uint16_t opcode;
	uint16_t unsignedOpcode;
};

constexpr TextureAtomic kTextureAtomics[] = {
	{ "atomic_fetch_add", AtomicOp::Fetch, spirv::OpAtomicIAdd, spirv::OpAtomicIAdd },
	{ "atomic_fetch_sub", AtomicOp::Fetch, spirv::OpAtomicISub, spirv::OpAtomicISub },
	{ "atomic_fetch_and", AtomicOp::Fetch, spirv::OpAtomicAnd, spirv::OpAtomicAnd },
	{ "atomic_fetch_or", AtomicOp::Fetch, spirv::OpAtomicOr, spirv::OpAtomicOr },
	{ "atomic_fetch_xor", AtomicOp::Fetch, spirv::OpAtomicXor, spirv::OpAtomicXor },
	{ "atomic_fetch_min", AtomicOp::Fetch, spirv::OpAtomicSMin, spirv::OpAtomicUMin },
	{ "atomic_fetch_max", AtomicOp::Fetch, spirv::OpAtomicSMax, spirv::OpAtomicUMax },
	{ "atomic_exchange", AtomicOp::Exchange, spirv::OpAtomicExchange, spirv::OpAtomicExchange },
	{ "atomic_compare_exchange_weak", AtomicOp::CompareExchange, spirv::OpAtomicCompareExchange,
		spirv::OpAtomicCompareExchange },
	{ "atomic_load", AtomicOp::Load, spirv::OpAtomicLoad, spirv::OpAtomicLoad },
	{ "atomic_store", AtomicOp::Store, spirv::OpAtomicStore, spirv::OpAtomicStore },
};

} // namespace

// The parameters of the entry point an atomic method is called on. Vulkan wants the image of an atomic to have
// the format R32ui or R32i, which is part of its type, so the parameter is declared with it before the body
// is emitted.
std::set<std::string> atomicTextureReceivers(const Statement& body) {
	std::set<std::string> names;
	collectReceivers(body, names);
	return names;
}

// texture.atomic_*(...) on an access::read_write texture of int or uint: OpImageTexelPointer, then the
// matching OpAtomic* on the texel's first channel. The value is a vector of the texture's own element type
// or a number (put in every channel, of which only the first is used), the coordinate is an unsigned
// vector, and a texture with layers takes them as one more argument, exactly as write does. The fetches
// and the exchange return the first channel's old value with the channels a one-channel texel reads as
// (0, 0, 1) behind it.
Id Emitter::emitTextureAtomic(const Expression& call, const Binding& texture) {
	const std::string& method = call.left->memberName;
	const TextureAtomic* function = nullptr;
	for (const TextureAtomic& candidate: kTextureAtomics) {
		if (method == candidate.method) {
			function = &candidate;
		}
	}
	const Type& textureType = texture.pointeeMsl;
	const ResourceKind kind = textureType.resource;
	const ScalarKind element = textureType.scalar;
	if (!function) {
		throw CompileError("the texture method \"" + method + "\" is not a Metal texture atomic; Metal has "
			"atomic_fetch_add, sub, and, or, xor, min and max, atomic_exchange, atomic_compare_exchange_weak, "
			"atomic_load and atomic_store");
	}
	if (textureType.textureAccess != TextureAccess::ReadWrite || textureType.isDepth || textureType.isMultisampled
		|| (element != ScalarKind::Int && element != ScalarKind::UInt)) {
		throw CompileError("\"" + method + "\" is a method of an access::read_write texture of int or uint only, "
			"as Apple's library declares it");
	}
	// Apple's library declares the atomics on the 1D, 2D and 3D kinds, their arrays and texture_buffer: a cube or a
	// cube array has none (tier 2: Apple's compiler reports "no member named atomic_fetch_add" for texturecube).
	if (kind == ResourceKind::TextureCube || kind == ResourceKind::TextureCubeArray) {
		throw CompileError("\"" + method + "\" is not a method of " + resourceKindName(kind) + "; texture atomics are "
			"declared on texture1d, texture1d_array, texture2d, texture2d_array, texture3d and texture_buffer only");
	}
	if (texture.pointeeType != _types.storageImage(kind, textureType.textureAccess, element, true)) {
		throw CompileError("\"" + method + "\" needs a texture parameter of the entry point itself: a texture "
			"an atomic reaches is declared with the format R32ui or R32i, which a helper function's parameter is not");
	}

	const size_t layers = layerArguments(kind);
	const uint32_t width = storageCoordinateWidth(kind);
	const std::string suffix = width == 1 ? std::string() : std::to_string(width);
	const bool store = function->kind == AtomicOp::Store;
	const size_t coordinateAt = store ? 1 : 0;
	const size_t operands = function->kind == AtomicOp::Load ? 0 : function->kind == AtomicOp::CompareExchange ? 2
		: store ? 0 : 1;
	if (call.arguments.size() != coordinateAt + 1 + layers + operands) {
		throw CompileError(method + " takes " + std::string(store ? "the value, " : "") + "a uint" + suffix + " or ushort"
			+ suffix + " coordinate" + (layers ? " and the layer" : "")
			+ (function->kind == AtomicOp::CompareExchange ? ", &expected and the desired value"
				: function->kind == AtomicOp::Fetch || function->kind == AtomicOp::Exchange ? " and the value" : "")
			+ ", and no memory order");
	}

	Id coordinate = emitExpression(*call.arguments[coordinateAt]);
	const Id coordinateType = _builder.typeOf(coordinate);
	const bool unsignedVector = _types.vectorWidth(coordinateType) == width && !_types.isFloat(coordinateType)
		&& !_types.isSignedInt(coordinateType) && (_types.bitWidth(coordinateType) == 32 || _types.bitWidth(coordinateType) == 16);
	if (!unsignedVector) {
		throw CompileError("the coordinate of " + method + " has to be a uint" + suffix + " or a ushort" + suffix);
	}
	coordinate = convert(coordinate, coordinateType, _types.vector(ScalarKind::UInt, width));
	coordinate = appendLayers(coordinate, kind, call.arguments, coordinateAt + 1, method);

	const Id channel = _types.scalar(element);
	const Id texelType = _types.vector(element, 4);
	// A value is the texture's own vector or a number, as for write; only its first channel is stored.
	const auto operand = [&](const Expression& argument) {
		const Id value = emitNonComponent(argument, method);
		const Id valueType = _builder.typeOf(value);
		const bool numeric = _types.vectorWidth(valueType) == 1 && _types.bitWidth(valueType) >= 8;
		if (valueType != texelType && !numeric) {
			throw CompileError(method + " takes a " + scalarKindName(element) + "4 or a number as its value");
		}
		return valueType == texelType ? _builder.emitTyped(spirv::OpCompositeExtract, channel, { value, 0u })
			: convert(value, valueType, channel);
	};
	const auto oneChannelTexel = [&](Id first) {
		const Id zero = _builder.emitDeclTyped(spirv::OpConstant, channel, { 0u });
		const Id one = _builder.emitDeclTyped(spirv::OpConstant, channel, { 1u });
		return _builder.emitTyped(spirv::OpCompositeConstruct, texelType, { first, zero, zero, one });
	};

	const Id pointer = _builder.emitTyped(spirv::OpImageTexelPointer,
		_types.pointer(spirv::StorageClass::Image, channel), { texture.id, coordinate, constantU32(0) });
	const Id scope = constantU32(1);  // Device
	const Id semantics = constantU32(0);  // Relaxed
	const uint16_t opcode = element == ScalarKind::Int ? function->opcode : function->unsignedOpcode;

	switch (function->kind) {
		case AtomicOp::Load:
			return oneChannelTexel(_builder.emitTyped(opcode, channel, { pointer, scope, semantics }));
		case AtomicOp::Store:
			_builder.emit(opcode, { pointer, scope, semantics, operand(*call.arguments[0]) });
			return InvalidId;
		case AtomicOp::Fetch:
		case AtomicOp::Exchange:
			return oneChannelTexel(_builder.emitTyped(opcode, channel,
				{ pointer, scope, semantics, operand(*call.arguments[coordinateAt + 1 + layers]) }));
		case AtomicOp::CompareExchange: {
			const Expression& expectedArgument = *call.arguments[coordinateAt + 1 + layers];
			const Expression* expected = expectedArgument.kind == ExpressionKind::Unary
				&& expectedArgument.unaryOperator == UnaryOperator::AddressOf
				&& expectedArgument.left->kind == ExpressionKind::Identifier ? expectedArgument.left.get() : nullptr;
			const Binding* found = expected ? findBinding(*expected) : nullptr;
			if (!found || !found->isPointer || found->isBuffer || found->isAddress
				|| found->storageClass != spirv::StorageClass::Function || found->bufferPointeeType != InvalidId
				|| found->pointeeType != texelType || found->readOnly) {
				throw CompileError(method + " takes &expected, the address of a local " + scalarKindName(element)
					+ "4 that is not const, as its " + (layers ? "fourth" : "third") + " argument");
			}
			const Id desired = operand(*call.arguments[coordinateAt + 2 + layers]);
			const Id expectedValue = _builder.emitTyped(spirv::OpLoad, texelType, { found->id });
			const Id comparator = _builder.emitTyped(spirv::OpCompositeExtract, channel, { expectedValue, 0u });
			const Id old = _builder.emitTyped(opcode, channel,
				{ pointer, scope, semantics, semantics, desired, comparator });
			// The old value is what expected takes on failure, and equals it on success.
			_builder.emit(spirv::OpStore, { found->id,
				_builder.emitTyped(spirv::OpCompositeInsert, texelType, { old, expectedValue, 0u }) });
			return _builder.emitTyped(spirv::OpIEqual, _boolType, { old, comparator });
		}
	}
	return InvalidId;
}

} // namespace mslc
