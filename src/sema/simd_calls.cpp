#include "sema/emitter.h"

namespace mslc {

namespace {

// Execution scope Subgroup, which is what Metal's simdgroup is.
constexpr uint32_t kSubgroupScope = 3;

// The GroupOperation operand of an arithmetic group instruction.
constexpr uint32_t kReduce = 0;
constexpr uint32_t kInclusiveScan = 1;
constexpr uint32_t kExclusiveScan = 2;

enum class SimdKind { Arithmetic, All, Any, IsFirst, Broadcast, BroadcastFirst };
enum class SimdOperator { Sum, Product, Min, Max, And, Or, Xor };

struct SimdFunction {
	const char* name;
	SimdKind kind;
	SimdOperator op;
	uint32_t groupOperation;
};

constexpr SimdFunction kSimdFunctions[] = {
	{ "simd_sum", SimdKind::Arithmetic, SimdOperator::Sum, kReduce },
	{ "simd_product", SimdKind::Arithmetic, SimdOperator::Product, kReduce },
	{ "simd_min", SimdKind::Arithmetic, SimdOperator::Min, kReduce },
	{ "simd_max", SimdKind::Arithmetic, SimdOperator::Max, kReduce },
	{ "simd_and", SimdKind::Arithmetic, SimdOperator::And, kReduce },
	{ "simd_or", SimdKind::Arithmetic, SimdOperator::Or, kReduce },
	{ "simd_xor", SimdKind::Arithmetic, SimdOperator::Xor, kReduce },
	{ "simd_prefix_inclusive_sum", SimdKind::Arithmetic, SimdOperator::Sum, kInclusiveScan },
	{ "simd_prefix_exclusive_sum", SimdKind::Arithmetic, SimdOperator::Sum, kExclusiveScan },
	{ "simd_prefix_inclusive_product", SimdKind::Arithmetic, SimdOperator::Product, kInclusiveScan },
	{ "simd_prefix_exclusive_product", SimdKind::Arithmetic, SimdOperator::Product, kExclusiveScan },
	{ "simd_all", SimdKind::All, SimdOperator::Sum, kReduce },
	{ "simd_any", SimdKind::Any, SimdOperator::Sum, kReduce },
	{ "simd_is_first", SimdKind::IsFirst, SimdOperator::Sum, kReduce },
	{ "simd_broadcast", SimdKind::Broadcast, SimdOperator::Sum, kReduce },
	{ "simd_broadcast_first", SimdKind::BroadcastFirst, SimdOperator::Sum, kReduce },
};

const SimdFunction* findSimdFunction(const std::string& name) {
	for (const SimdFunction& function: kSimdFunctions) {
		if (name == function.name) {
			return &function;
		}
	}
	return nullptr;
}

} // namespace

bool isSimdFunction(const std::string& name) {
	return findSimdFunction(name) != nullptr;
}

// The simd_* functions, as SPIR-V group non-uniform instructions over the Subgroup scope. Each
// capability is declared by the call that needs it.
Id Emitter::emitSimdCall(const Expression& expression, const std::string& name) {
	const SimdFunction& function = *findSimdFunction(name);
	const size_t arity = function.kind == SimdKind::IsFirst ? 0
		: function.kind == SimdKind::Broadcast ? 2 : 1;
	if (expression.arguments.size() != arity) {
		throw CompileError(name + " takes " + std::to_string(arity) + " argument"
			+ (arity == 1 ? "" : "s") + ", and this call passes " + std::to_string(expression.arguments.size()));
	}

	_types.requireCapability(spirv::Capability::GroupNonUniform);
	const Id scope = constantU32(kSubgroupScope);

	if (function.kind == SimdKind::IsFirst) {
		return _builder.emitTyped(spirv::OpGroupNonUniformElect, _boolType, { scope });
	}
	if (function.kind == SimdKind::All || function.kind == SimdKind::Any) {
		// A numeric argument counts as it does in an if, which is what Apple's overloads convert it by.
		_types.requireCapability(spirv::Capability::GroupNonUniformVote);
		const Id predicate = emitCondition(*expression.arguments[0]);
		return _builder.emitTyped(function.kind == SimdKind::All ? spirv::OpGroupNonUniformAll
			: spirv::OpGroupNonUniformAny, _boolType, { scope, predicate });
	}

	const Id value = emitNonComponent(*expression.arguments[0], name);
	const Id type = _builder.typeOf(value);
	const Id component = _types.vectorWidth(type) > 1 ? _types.componentOf(type) : type;
	const uint32_t bits = _types.bitWidth(type);
	// Apple declares these for 8, 16 and 32-bit integers and floats and their vectors, and refuses
	// a bool, a 64-bit type and anything that is not a scalar or a vector.
	if (_types.matrixInfo(type) || _types.isBool(component) || (bits != 8 && bits != 16 && bits != 32)) {
		throw CompileError(name + " takes a scalar or a vector of an 8, 16 or 32-bit integer or floating-point "
			"type, which this argument is not");
	}

	if (function.kind == SimdKind::Broadcast) {
		_types.requireCapability(spirv::Capability::GroupNonUniformBallot);
		// The lane is any value that converts to ushort, and has to be the same in every active thread.
		const Id lane = emitNonComponent(*expression.arguments[1], name);
		return _builder.emitTyped(spirv::OpGroupNonUniformBroadcast, type,
			{ scope, value, convert(lane, _builder.typeOf(lane), _uintType) });
	}
	if (function.kind == SimdKind::BroadcastFirst) {
		_types.requireCapability(spirv::Capability::GroupNonUniformBallot);
		return _builder.emitTyped(spirv::OpGroupNonUniformBroadcastFirst, type, { scope, value });
	}

	const bool isFloat = _types.isFloat(type);
	const bool isSigned = _types.isSignedInt(type);
	uint16_t opcode = 0;
	switch (function.op) {
		case SimdOperator::Sum: opcode = isFloat ? spirv::OpGroupNonUniformFAdd : spirv::OpGroupNonUniformIAdd; break;
		case SimdOperator::Product: opcode = isFloat ? spirv::OpGroupNonUniformFMul : spirv::OpGroupNonUniformIMul; break;
		case SimdOperator::Min:
			opcode = isFloat ? spirv::OpGroupNonUniformFMin
				: isSigned ? spirv::OpGroupNonUniformSMin : spirv::OpGroupNonUniformUMin;
			break;
		case SimdOperator::Max:
			opcode = isFloat ? spirv::OpGroupNonUniformFMax
				: isSigned ? spirv::OpGroupNonUniformSMax : spirv::OpGroupNonUniformUMax;
			break;
		case SimdOperator::And:
		case SimdOperator::Or:
		case SimdOperator::Xor:
			if (isFloat) {
				throw CompileError(name + " takes an integer type; Apple declares no float overload");
			}
			opcode = function.op == SimdOperator::And ? spirv::OpGroupNonUniformBitwiseAnd
				: function.op == SimdOperator::Or ? spirv::OpGroupNonUniformBitwiseOr
				: spirv::OpGroupNonUniformBitwiseXor;
			break;
	}
	_types.requireCapability(spirv::Capability::GroupNonUniformArithmetic);
	return _builder.emitTyped(opcode, type, { scope, function.groupOperation, value });
}

} // namespace mslc
