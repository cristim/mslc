#include "parser/constexpr_eval.h"

namespace mslc {

std::vector<const FunctionDecl*> Parser::functionsNamed(const std::string& name) const {
	if (_carriedIndex.empty()) {
		for (const auto& helper: _carriedHelpers) {
			_carriedIndex[helper->name].push_back(helper.get());
		}
	}
	std::vector<const FunctionDecl*> found;
	if (const auto carried = _carriedIndex.find(name); carried != _carriedIndex.end()) {
		found = carried->second;
	}
	// A member function is renamed after it is added, so the index stops while a class is read.
	while (_classDepth == 0 && _indexedHelpers < _unit.helpers.size()) {
		_helperIndex[_unit.helpers[_indexedHelpers].name].push_back(_indexedHelpers);
		++_indexedHelpers;
	}
	if (const auto own = _helperIndex.find(name); own != _helperIndex.end()) {
		for (size_t i: own->second) {
			found.push_back(&_unit.helpers[i]);
		}
	}
	for (size_t i = _indexedHelpers; i < _unit.helpers.size(); ++i) {
		if (_unit.helpers[i].name == name) {
			found.push_back(&_unit.helpers[i]);
		}
	}
	return found;
}

bool Parser::declaresElsewhere(const std::string& name, const std::vector<std::string>& listed) const {
	const auto unqualified = [](const std::string& full) {
		const size_t colon = full.rfind("::");
		return colon == std::string::npos ? full : full.substr(colon + 2);
	};
	const std::string base = unqualified(name);
	const auto other = [&](const std::string& full) {
		return unqualified(full) == base && std::find(listed.begin(), listed.end(), full) == listed.end();
	};
	return std::any_of(_unit.helpers.begin(), _unit.helpers.end(), [&](const FunctionDecl& f) { return other(f.name); })
		|| std::any_of(_carriedHelpers.begin(), _carriedHelpers.end(), [&](const auto& f) { return other(f->name); })
		|| std::any_of(_unit.functionTemplates.begin(), _unit.functionTemplates.end(), other);
}

bool Parser::mentionsCall(const Expression& expression) const {
	if (expression.kind == ExpressionKind::Call && expression.left
		&& expression.left->kind == ExpressionKind::Identifier) {
		const Expression& callee = *expression.left;
		const auto declares = [&](const std::string& name) {
			return _unit.functionTemplates.count(name) != 0 || !functionsNamed(name).empty();
		};
		if (declares(callee.name) || std::any_of(callee.overloadNames.begin(), callee.overloadNames.end(), declares)) {
			return true;
		}
	}
	const auto below = [&](const ExpressionPtr& child) { return child && mentionsCall(*child); };
	return below(expression.left) || below(expression.right)
		|| std::any_of(expression.arguments.begin(), expression.arguments.end(), below)
		|| std::any_of(expression.elements.begin(), expression.elements.end(),
			[&](const InitializerElement& element) { return below(element.value); });
}

int64_t Parser::evaluateCall(const Expression& expression, bool attribute) const {
	ScalarValue value;
	try {
		value = ConstexprEvaluator(*this).run(expression);
	} catch (const EvalError& error) {
		// A plain CompileError: static_assert reads a subclass as something to act on.
		throw CompileError(error.what());
	}
	if (isFloatKind(value.kind)) {
		throw CompileError("a float is not an integer constant expression");
	}
	if (_unit.scopedEnums.count(value.enumName)) {
		throw CompileError("a value of scoped enum " + value.enumName + " is not an integer constant expression");
	}
	if (value.kind == ScalarKind::ULong && value.integer > INT64_MAX) {
		throw CompileError("an integer constant is too large");
	}
	if (attribute && (value.kind == ScalarKind::Bool || value.kind == ScalarKind::Long
		|| value.kind == ScalarKind::ULong)) {
		throw CompileError("a bool or a long is not an index; use an int or a uint");
	}
	return static_cast<int64_t>(value.integer);
}

ScalarKind Parser::callKind(const Expression& expression) const {
	const auto kind = ConstexprEvaluator(*this).kindOf(expression);
	return !kind || kind->kind == ScalarKind::Bool ? ScalarKind::Int : promotedKind(kind->kind);
}

void Parser::annotateConstant(Expression& expression, Demand demand) {
	if (!mentionsCall(expression)) {
		return;
	}
	if (expression.kind == ExpressionKind::InitList) {
		for (InitializerElement& element: expression.elements) {
			annotateConstant(*element.value, demand);
		}
		return;
	}
	if (expression.kind == ExpressionKind::Construct && expression.constructType
		&& !isScalarValueType(*expression.constructType)) {
		for (ExpressionPtr& argument: expression.arguments) {
			annotateConstant(*argument, demand);
		}
		return;
	}
	try {
		const ScalarValue value = ConstexprEvaluator(*this).run(expression);
		auto literal = std::make_shared<Expression>();
		literal->line = expression.line;
		if (isFloatKind(value.kind)) {
			literal->kind = ExpressionKind::FloatLiteral;
			literal->floatValue = value.number;
			literal->floatIsHalf = value.kind == ScalarKind::Half;
		} else if (value.kind == ScalarKind::Bool) {
			literal->kind = ExpressionKind::BoolLiteral;
			literal->boolValue = value.integer != 0;
		} else {
			literal->kind = ExpressionKind::IntLiteral;
			literal->intKind = value.kind;
			literal->intValue = value.integer;
			literal->enumName = value.enumName;
		}
		expression.constantValue = std::move(literal);
	} catch (const EvalError& error) {
		if (demand == Demand::Required || (demand == Demand::UnlessUnsupported && !error.unsupported)) {
			throw CompileError(error.what());
		}
	}
}

void Parser::noteConstexprValue(const VariableDeclaration& declaration, bool local) {
	const Type& type = declaration.type;
	Expression* initializer = declaration.initializer.get();
	if (!initializer || type.isPointer || type.resource != ResourceKind::None || type.isAtomic) {
		return;
	}
	const bool scalar = isScalarValueType(type);
	const bool integer = scalar && !isFloatKind(type.scalar);
	// A constant at file scope and a constexpr local have to be constant; a const integer local is one if it can be.
	if (!local) {
		annotateConstant(*initializer, Demand::Required);
	} else if (type.isConstexpr && type.namedType.empty() && type.vectorWidth == 0 && !type.isMatrix()) {
		annotateConstant(*initializer, Demand::UnlessUnsupported);
	} else if (type.isConst && integer) {
		annotateConstant(*initializer, Demand::Optional);
	}
	if (!scalar || !(!local || type.isConstexpr || (type.isConst && integer))) {
		return;
	}
	try {
		const ScalarValue value = ConstexprEvaluator(*this).initial(*initializer, type.scalar, type.enumName);
		if (local) {
			_blocks.back().values[declaration.name] = value;
		} else {
			_constantValues[declaration.name] = value;
		}
	} catch (const EvalError&) {
		// Not a constant: reading the name says so where it matters.
	}
}

} // namespace mslc
