#include "parser/internal.h"

namespace mslc {

std::optional<Type> Parser::argumentType(const Expression& expression) const {
	const auto scalar = [](ScalarKind kind) {
		Type type;
		type.scalar = kind;
		return type;
	};
	const auto isArithmetic = [](const std::optional<Type>& type) {
		return type && !type->isPointer && !type->arrayLength && type->namedType.empty() && !type->isMatrix()
			&& type->resource == ResourceKind::None && !type->isAtomic && type->scalar != ScalarKind::Void
			&& type->scalar != ScalarKind::Double;
	};
	// A value of an arithmetic type as an operator's result: unqualified, unpacked and no longer an enum.
	const auto value = [](Type type) {
		Type result;
		result.scalar = type.scalar;
		result.vectorWidth = type.vectorWidth;
		return result;
	};

	switch (expression.kind) {
	case ExpressionKind::IntLiteral: {
		if (!expression.enumName.empty()) {
			return std::nullopt;
		}
		return scalar(expression.isSizeof ? ScalarKind::ULong : expression.intKind);
	}
	case ExpressionKind::Sizeof:
		return scalar(ScalarKind::ULong);
	case ExpressionKind::FloatLiteral:
		return scalar(expression.floatIsHalf ? ScalarKind::Half : ScalarKind::Float);
	case ExpressionKind::BoolLiteral:
		return scalar(ScalarKind::Bool);
	case ExpressionKind::Construct:
	case ExpressionKind::InitList:
		return expression.constructType;
	case ExpressionKind::Comma:
		return argumentType(*expression.right);
	case ExpressionKind::Identifier: {
		if (_structBody) {
			for (const StructField& field: _structBody->fields) {
				if (field.name == expression.name) {
					return std::nullopt;
				}
			}
		}
		if (!expression.fileScope) {
			// The innermost declaration decides, also when it recorded no type.
			for (auto scope = _blocks.rbegin(); scope != _blocks.rend(); ++scope) {
				if (scope->names.count(expression.name)) {
					const auto type = scope->objectTypes.find(expression.name);
					return type == scope->objectTypes.end() ? std::nullopt : std::optional<Type>(type->second);
				}
			}
		}
		for (const VariableDeclaration& global: _unit.globals) {
			if (global.name == expression.name && !global.type.isAuto) {
				return global.type;
			}
		}
		return std::nullopt;
	}
	case ExpressionKind::Index: {
		std::optional<Type> base = argumentType(*expression.left);
		if (!base || (base->isPointer && base->arrayLength)) {
			return std::nullopt;
		}
		if (base->arrayLength) {
			base->dropOuterDimension();
		} else if (base->isPointer) {
			base->isPointer = false;
			base->dropOuterDimension();
		} else if (isArithmetic(base) && base->vectorWidth) {
			return scalar(base->scalar);
		} else {
			return std::nullopt;
		}
		return base;
	}
	case ExpressionKind::Member: {
		const std::optional<Type> base = argumentType(*expression.left);
		if (!base || base->arrayLength) {
			return std::nullopt;
		}
		if (const StructDecl* decl = base->namedType.empty() ? nullptr : _unit.findStruct(base->namedType)) {
			for (const StructField& field: decl->fields) {
				if (field.name == expression.memberName) {
					return field.type;
				}
			}
			return std::nullopt;
		}
		const std::string& member = expression.memberName;
		if (!isArithmetic(base) || !base->vectorWidth || member.empty() || member.size() > 4
			|| (member.find_first_not_of("xyzw") != std::string::npos
				&& member.find_first_not_of("rgba") != std::string::npos)) {
			return std::nullopt;
		}
		Type result = scalar(base->scalar);
		result.vectorWidth = member.size() == 1 ? 0 : static_cast<uint32_t>(member.size());
		return result;
	}
	case ExpressionKind::Call: {
		// A constructor's call makes its struct; no other call is typed here.
		for (const auto& [name, info]: _constructors) {
			if (!info.hasTemplate && expression.left && expression.left->kind == ExpressionKind::Identifier
				&& info.helper == expression.left->name) {
				Type type;
				type.namedType = name;
				return type;
			}
		}
		return std::nullopt;
	}
	case ExpressionKind::Conditional: {
		if (expression.arguments.size() != 2) {
			return std::nullopt;
		}
		const std::optional<Type> a = argumentType(*expression.arguments[0]);
		const std::optional<Type> b = argumentType(*expression.arguments[1]);
		return a && b && typeName(*a) == typeName(*b) ? a : std::nullopt;
	}
	case ExpressionKind::Unary: {
		const std::optional<Type> operand = argumentType(*expression.left);
		const UnaryOperator op = expression.unaryOperator;
		if (!isArithmetic(operand) || op == UnaryOperator::AddressOf) {
			return std::nullopt;
		}
		if (op == UnaryOperator::Not) {
			return operand->vectorWidth ? std::nullopt : std::optional<Type>(scalar(ScalarKind::Bool));
		}
		Type result = value(*operand);
		if (!result.vectorWidth && (op == UnaryOperator::Negate || op == UnaryOperator::Plus
			|| op == UnaryOperator::BitNot)) {
			result.scalar = promotedKind(result.scalar);
		}
		return result;
	}
	case ExpressionKind::Binary: {
		const std::optional<Type> a = argumentType(*expression.left);
		const std::optional<Type> b = argumentType(*expression.right);
		if (!isArithmetic(a) || !isArithmetic(b)) {
			return std::nullopt;
		}
		const BinaryOperator op = expression.binaryOperator;
		const bool scalars = !a->vectorWidth && !b->vectorWidth;
		if (op == BinaryOperator::Less || op == BinaryOperator::LessEqual || op == BinaryOperator::Greater
			|| op == BinaryOperator::GreaterEqual || op == BinaryOperator::Equal || op == BinaryOperator::NotEqual
			|| op == BinaryOperator::LogicalAnd || op == BinaryOperator::LogicalOr) {
			return scalars ? std::optional<Type>(scalar(ScalarKind::Bool)) : std::nullopt;
		}
		if (!scalars) {
			if (a->vectorWidth && b->vectorWidth && (a->vectorWidth != b->vectorWidth || a->scalar != b->scalar)) {
				return std::nullopt;
			}
			return value(a->vectorWidth ? *a : *b);
		}
		if (op == BinaryOperator::ShiftLeft || op == BinaryOperator::ShiftRight) {
			return scalar(promotedKind(a->scalar));
		}
		for (const ScalarKind floating: { ScalarKind::Float, ScalarKind::Half }) {
			if (a->scalar == floating || b->scalar == floating) {
				return scalar(floating);
			}
		}
		return scalar(commonKind(promotedKind(a->scalar), promotedKind(b->scalar)));
	}
	default:
		return std::nullopt;
	}
}

} // namespace mslc
