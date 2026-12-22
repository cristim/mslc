#include "parser/internal.h"

namespace mslc {

void Parser::parseTrailingReturnType(FunctionDecl& decl, const std::string& quoted, bool allowStdArray,
	bool checkLowered) {
	if (!at(TokenKind::Arrow)) {
		return;
	}
	if (!decl.returnType.isAuto) {
		throw CompileError(quoted + " has a trailing return type, which needs \"auto\" before its name");
	}
	advance();
	if (atKeyword("decltype")) {
		advance();
		expect(TokenKind::LParen, "after decltype");
		if (at(TokenKind::LParen)) {
			throw CompileError(quoted + " returns decltype((...)), which is a reference; that is not lowered");
		}
		decl.decltypeReturn = std::shared_ptr<const Expression>(parseExpression());
		expect(TokenKind::RParen, "to close decltype");
		return;
	}
	decl.returnType = parseType(true);
	if (at(TokenKind::Ampersand) || at(TokenKind::AndAnd)) {
		throw CompileError(quoted + " has a reference as its trailing return type, which is not lowered");
	}
	if (checkLowered) {
		rejectUnloweredReturn(decl.returnType, quoted, allowStdArray);
	}
}

void Parser::refuseUncaptured(const std::string& name) const {
	for (size_t i = _blocks.size(); i-- > 0;) {
		const auto entry = _blocks[i].names.find(name);
		if (entry == _blocks[i].names.end()) {
			continue;
		}
		// An empty value is a local; anything else is what a using declaration names.
		if (i < _lambdaBase && entry->second.empty()) {
			throw CompileError("a lambda uses \"" + name + "\" of the enclosing function without capturing it");
		}
		return;
	}
	if ((_lambdaMemberFields && _lambdaMemberFields->count(name)) || _lambdaMemberFunctions.count(name)) {
		throw CompileError("a lambda that captures this is not lowered (it uses the member \"" + name + "\")");
	}
}

// [expr.prim.lambda] as the struct C++ describes: an instance of a type of its own whose operator() is the body.
// The type's name has a space and parentheses, so no source can spell it and every diagnostic says "lambda".
ExpressionPtr Parser::parseLambda() {
	const size_t atLine = line();
	// An instance of a function template is read by a parser whose structs sema never sees.
	if (_inInstance || _frozenClasses) {
		throw CompileError("a lambda in a function template is not lowered yet");
	}
	if (_blocks.empty()) {
		throw CompileError("a lambda outside a function body is not lowered");
	}
	if (_position >= 2 && _tokens[_position - 1].kind == TokenKind::Plus) {
		const Token& before = _tokens[_position - 2];
		if (before.kind == TokenKind::Assign || before.kind == TokenKind::LParen || before.kind == TokenKind::Comma
			|| before.text == "return") {
			throw CompileError("converting a lambda to a function pointer is not lowered");
		}
	}
	expect(TokenKind::LBracket, "to open a lambda's captures");
	if (!match(TokenKind::RBracket)) {
		throw CompileError("a lambda capture is not lowered yet");
	}

	const std::string name = "(lambda " + std::to_string(++_lambdaCount) + ")";
	const std::string quoted = "a lambda";
	StructDecl closure;
	closure.name = name;
	_unit.structs.push_back(std::move(closure));

	FunctionDecl call;
	call.name = name + "::operator()";
	call.line = atLine;
	call.order = _bodyOrder;
	call.globalsBefore = _unit.globals.size();
	call.isLocal = true;
	call.returnType.isAuto = true;
	Parameter object;
	object.type.namedType = name;
	object.type.isConst = true;
	object.type.addressSpace = AddressSpace::Thread;
	object.name = "this";
	call.parameters.push_back(std::move(object));

	// The body has no enclosing switch, declaration or member function.
	const size_t outerBase = _lambdaBase;
	const std::set<std::string>* outerFields = _memberFields;
	const std::map<std::string, bool> outerFunctions = _memberFunctions;
	const std::set<std::string>* outerLambdaFields = _lambdaMemberFields;
	const std::map<std::string, bool> outerLambdaFunctions = _lambdaMemberFunctions;
	const int outerSwitchDepth = _switchDepth;
	std::vector<StatementPtr> outerTail = std::move(_declaratorTail);
	_declaratorTail.clear();
	{
		const LocalScope parameters(*this);
		_lambdaBase = _blocks.size() - 1;
		if (_memberFields) {
			_lambdaMemberFields = _memberFields;
			_lambdaMemberFunctions = _memberFunctions;
		}
		_memberFields = nullptr;
		_memberFunctions.clear();
		_switchDepth = 0;
		if (match(TokenKind::LParen)) {
			parseHelperParameters(call, quoted);
		}
		if (atKeyword("mutable") || atKeyword("constexpr") || atKeyword("noexcept")) {
			throw CompileError(quoted + " declared " + std::string(current().text) + " is not lowered yet");
		}
		parseTrailingReturnType(call, quoted, false);
		call.body = parseCompoundStatement(true);
	}
	// An exception skips this and ends the parse, except where a caller backtracks over a type, which
	// reads no lambda.
	_lambdaBase = outerBase;
	_memberFields = outerFields;
	_memberFunctions = outerFunctions;
	_lambdaMemberFields = outerLambdaFields;
	_lambdaMemberFunctions = outerLambdaFunctions;
	_switchDepth = outerSwitchDepth;
	_declaratorTail = std::move(outerTail);
	_unit.helpers.push_back(std::move(call));

	auto value = std::make_unique<Expression>();
	value->kind = ExpressionKind::InitList;
	value->line = atLine;
	value->constructType = Type();
	value->constructType->namedType = name;
	value->namesConcreteStruct = true;
	return value;
}

} // namespace mslc
