#include "parser/constexpr_eval.h"

namespace mslc {

void Parser::ConstexprEvaluator::declare(const VariableDeclaration& declaration, bool initialise) {
	const Type& type = declaration.type;
	if ((!type.isAuto && !isScalarValueType(type)) || declaration.isReference || type.isStatic || declaration.sampler
		|| type.addressSpace == AddressSpace::Threadgroup || !declaration.deferredLengths.empty()) {
		throw unsupported("the local \"" + declaration.name + "\" is not a scalar");
	}
	Local local;
	local.kind = type.scalar;
	local.enumName = type.enumName;
	if (initialise && declaration.initializer) {
		if (type.isAuto) {
			const ScalarValue value = run(*declaration.initializer);
			local.kind = value.kind;
			local.enumName = value.enumName;
			local.value = value;
		} else {
			local.value = initial(*declaration.initializer, type.scalar, type.enumName);
		}
	}
	frames.back().scopes.back()[declaration.name] = std::move(local);
}

Parser::ConstexprEvaluator::Flow Parser::ConstexprEvaluator::scoped(const Statement& statement) {
	frames.back().scopes.emplace_back();
	const Flow flow = exec(statement);
	frames.back().scopes.pop_back();
	return flow;
}

Parser::ConstexprEvaluator::Flow Parser::ConstexprEvaluator::exec(const Statement& statement) {
	const Guard guard(*this);
	switch (statement.kind) {
		case StatementKind::Compound: {
			frames.back().scopes.emplace_back();
			Flow flow = Flow::Normal;
			for (const StatementPtr& child: statement.children) {
				flow = exec(*child);
				if (flow != Flow::Normal) {
					break;
				}
			}
			frames.back().scopes.pop_back();
			return flow;
		}
		case StatementKind::ExpressionStatement:
			if (!statement.refusal.empty() || statement.assertCondition) {
				throw notConstant(statement.refusal.empty() ? "a static_assert waits for lowering" : statement.refusal);
			}
			if (statement.expression) {
				eval(*statement.expression);
			}
			return Flow::Normal;
		case StatementKind::DeclarationStatement:
			declare(*statement.declaration, true);
			return Flow::Normal;
		case StatementKind::If:
			if (truth(eval(*statement.expression))) {
				return scoped(*statement.thenBranch);
			}
			return statement.elseBranch ? scoped(*statement.elseBranch) : Flow::Normal;
		case StatementKind::For: {
			frames.back().scopes.emplace_back();
			if (statement.forInitializer) {
				declare(*statement.forInitializer, true);
			}
			Flow flow = Flow::Normal;
			while (!statement.forCondition || truth(eval(*statement.forCondition))) {
				flow = scoped(*statement.forBody);
				if (flow == Flow::Break || flow == Flow::Return) {
					break;
				}
				if (statement.forIncrement) {
					eval(*statement.forIncrement);
				}
			}
			frames.back().scopes.pop_back();
			return flow == Flow::Return ? flow : Flow::Normal;
		}
		case StatementKind::While: {
			bool enter = statement.isDoWhile || truth(eval(*statement.whileCondition));
			while (enter) {
				const Flow flow = scoped(*statement.whileBody);
				if (flow == Flow::Return) {
					return flow;
				}
				enter = flow != Flow::Break && truth(eval(*statement.whileCondition));
			}
			return Flow::Normal;
		}
		case StatementKind::Switch: return execSwitch(statement);
		case StatementKind::Return:
			returned = {};
			if (statement.expression) {
				const Type* braced = statement.expression->constructType ? &*statement.expression->constructType : nullptr;
				returned = statement.expression->kind == ExpressionKind::InitList && !braced
					? braceReturn(*statement.expression) : eval(*statement.expression);
			}
			return Flow::Return;
		case StatementKind::Break: return Flow::Break;
		case StatementKind::Continue: return Flow::Continue;
		case StatementKind::Discard: throw notConstant("discard_fragment is not a constant expression");
	}
	throw unsupported("this statement is not evaluated");
}

Parser::ScalarValue Parser::ConstexprEvaluator::braceReturn(const Expression& list) {
	if (list.elements.empty()) {
		return {ScalarKind::Int, 0, 0.0, {}};
	}
	if (list.elements.size() != 1) {
		throw unsupported("a braced list of several values is not evaluated");
	}
	return eval(*list.elements.front().value);
}

Parser::ConstexprEvaluator::Flow Parser::ConstexprEvaluator::execSwitch(const Statement& statement) {
	ScalarValue selector = eval(*statement.expression);
	selector = convert(selector, arithmeticKind(selector.kind, selector.kind));
	frames.back().scopes.emplace_back();
	size_t chosen = statement.switchCases.size();
	for (size_t i = 0; i < statement.switchCases.size(); ++i) {
		const SwitchCase& label = statement.switchCases[i];
		if (!label.value) {
			if (chosen == statement.switchCases.size()) {
				chosen = i;
			}
		} else if (convert(eval(*label.value), selector.kind).integer == selector.integer) {
			chosen = i;
			break;
		}
	}
	for (const StatementPtr& child: statement.switchPreamble) {
		if (child->kind == StatementKind::DeclarationStatement) {
			declare(*child->declaration, false);
		}
	}
	Flow flow = Flow::Normal;
	for (size_t i = chosen; i < statement.switchCases.size() && flow == Flow::Normal; ++i) {
		for (const StatementPtr& child: statement.switchCases[i].body) {
			flow = exec(*child);
			if (flow != Flow::Normal) {
				break;
			}
		}
	}
	frames.back().scopes.pop_back();
	return flow == Flow::Break ? Flow::Normal : flow;
}

} // namespace mslc
