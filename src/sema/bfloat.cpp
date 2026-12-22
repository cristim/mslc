// bfloat (MSL 2.1, 2.24, 3.1). A value is its 16 bits in a struct of one ushort: a type of its own, which no
// integer or float instruction takes. Arithmetic is done in float and rounded back to nearest even, which is
// the correctly rounded bfloat result for one + - * or /, float having more than twice bfloat's 8 bits.
#include "sema/emitter.h"

namespace mslc {

Id Emitter::bfloatBits(Id value) {
	return _builder.emitTyped(spirv::OpCompositeExtract, _types.scalar(ScalarKind::UShort), { value, 0u });
}

Id Emitter::bfloatFromBits(Id bits) {
	return _builder.emitTyped(spirv::OpCompositeConstruct, _types.scalar(ScalarKind::BFloat), { bits });
}

// Exact: a bfloat is the upper half of a float.
Id Emitter::bfloatToFloat(Id value) {
	const Id word = _builder.emitTyped(spirv::OpUConvert, _uintType, { bfloatBits(value) });
	const Id shifted = _builder.emitTyped(spirv::OpShiftLeftLogical, _uintType, { word, constantU32(16) });
	return _builder.emitTyped(spirv::OpBitcast, _types.scalar(ScalarKind::Float), { shifted });
}

// Ties to even on the float's bits, so no float mode of the driver takes part. A carry out of the largest finite
// value gives infinity. A NaN keeps its upper half with the quiet bit set, so a low payload does not turn into
// an infinity.
Id Emitter::floatToBFloat(Id value) {
	const auto emit = [&](uint16_t opcode, Id a, Id b) { return _builder.emitTyped(opcode, _uintType, { a, b }); };
	const Id word = _builder.emitTyped(spirv::OpBitcast, _uintType, { value });
	const Id upper = emit(spirv::OpShiftRightLogical, word, constantU32(16));
	const Id odd = emit(spirv::OpBitwiseAnd, upper, constantU32(1));
	const Id biased = emit(spirv::OpIAdd, emit(spirv::OpIAdd, word, constantU32(0x7FFF)), odd);
	const Id rounded = emit(spirv::OpShiftRightLogical, biased, constantU32(16));
	const Id isNan = _builder.emitTyped(spirv::OpUGreaterThan, _boolType,
		{ emit(spirv::OpBitwiseAnd, word, constantU32(0x7FFFFFFF)), constantU32(0x7F800000) });
	const Id chosen = _builder.emitTyped(spirv::OpSelect, _uintType,
		{ isNan, emit(spirv::OpBitwiseOr, upper, constantU32(0x40)), rounded });
	return bfloatFromBits(_builder.emitTyped(spirv::OpUConvert, _types.scalar(ScalarKind::UShort), { chosen }));
}

// The implicit conversions: to float from a bfloat, and to a bfloat from an integer or a bool.
Id Emitter::convertBFloat(Id value, Id fromType, Id toType) {
	const Id floatType = _types.scalar(ScalarKind::Float);
	if (_types.isBFloat(fromType) && toType == floatType) {
		return bfloatToFloat(value);
	}
	if (_types.isBFloat(toType) && _types.vectorWidth(fromType) <= 1 && _types.bitWidth(fromType) != 0
		&& !_types.isFloat(fromType)) {
		return floatToBFloat(convert(value, fromType, floatType));
	}
	throw CompileError("a bfloat converts implicitly only to float, and a half or float converts to bfloat "
		"only by a cast");
}

// A cast, which reaches every numeric scalar through float.
Id Emitter::castBFloat(Id value, Id fromType, Id toType) {
	if (fromType == toType) {
		return value;
	}
	const Id floatType = _types.scalar(ScalarKind::Float);
	if (_types.isBFloat(fromType)) {
		return convert(bfloatToFloat(value), floatType, toType);
	}
	if (_types.vectorWidth(fromType) > 1 || _types.bitWidth(fromType) == 0) {
		throw CompileError("a bfloat is constructed from a numeric scalar");
	}
	return floatToBFloat(convert(value, fromType, floatType));
}

void Emitter::rejectHalfBesideBFloat(Id left, Id right) const {
	for (const Id type: { left, right }) {
		if (_types.isFloat(type) && _types.bitWidth(type) == 16) {
			throw CompileError("an operator does not take a bfloat beside a half");
		}
	}
}

Id Emitter::emitBFloatUnary(UnaryOperator op, Id operand) {
	switch (op) {
		case UnaryOperator::Plus: return operand;
		case UnaryOperator::Not:
			return _builder.emitTyped(spirv::OpLogicalNot, _boolType, { asCondition(operand) });
		case UnaryOperator::Negate: {
			// The sign bit flipped, a NaN's too.
			const Id ushortType = _types.scalar(ScalarKind::UShort);
			const Id sign = _builder.emitDeclTyped(spirv::OpConstant, ushortType, { 0x8000u });
			return bfloatFromBits(_builder.emitTyped(spirv::OpBitwiseXor, ushortType, { bfloatBits(operand), sign }));
		}
		default:
			throw CompileError("this unary operator is not lowered for a bfloat");
	}
}

// An operator with a bfloat on at least one side. Beside a float it is a float operator; beside a bfloat or an
// integer it is a bfloat one, computed in float.
Id Emitter::emitBFloatOperation(BinaryOperator op, Id left, Id right) {
	const Id leftType = _builder.typeOf(left);
	const Id rightType = _builder.typeOf(right);
	rejectHalfBesideBFloat(leftType, rightType);

	const auto widened = [&](Id value) {
		return _types.isBFloat(_builder.typeOf(value)) ? bfloatToFloat(value) : value;
	};
	if (_types.isFloat(leftType) || _types.isFloat(rightType)) {
		const Id wideLeft = widened(left);
		return emitBinaryOperation(op, wideLeft, widened(right));
	}

	if (!isComparisonOperator(op) && op != BinaryOperator::Add && op != BinaryOperator::Subtract
		&& op != BinaryOperator::Multiply && op != BinaryOperator::Divide) {
		throw CompileError(std::string("operator ") + binaryOperatorSpelling(op) + " needs integer operands");
	}
	const Id floatType = _types.scalar(ScalarKind::Float);
	const auto asFloat = [&](Id value) {
		const Id type = _builder.typeOf(value);
		if (_types.isBFloat(type)) {
			return bfloatToFloat(value);
		}
		if (_types.vectorWidth(type) > 1) {
			throw CompileError("an integer vector cannot be combined with a bfloat");
		}
		return convert(value, type, floatType);
	};
	const Id wideLeft = asFloat(left);
	const Id result = emitBinaryOperation(op, wideLeft, asFloat(right));
	return isComparisonOperator(op) ? result : floatToBFloat(result);
}

} // namespace mslc
