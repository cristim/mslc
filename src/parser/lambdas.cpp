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

} // namespace mslc
