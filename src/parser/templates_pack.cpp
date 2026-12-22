#include "parser/internal.h"

namespace mslc {

// Parameter packs of function templates. An instance is the template's tokens parsed again, so a pack is expanded
// in the tokens first: for a pack of n elements the template becomes an ordinary one with n template parameters,
// its function parameter pack n parameters, each under a name no source can spell, and every expansion written out.

namespace {

// A token, or a bracketed group: its opener, what is inside, and its closer.
struct Node {
	Token token;
	Token close;
	std::vector<Node> children;
	bool group = false;
	// A name that is not the pack although it is spelled like it: a member, or a local that hides it.
	bool hidden = false;

	bool is(TokenKind kind) const { return token.kind == kind; }
	bool word(std::string_view text) const { return !group && is(TokenKind::Identifier) && token.text == text; }
	bool identifier() const { return !group && is(TokenKind::Identifier); }
};

constexpr const char* kExpandedWhere = "a pack is expanded in a call's arguments, a braced list, a template "
	"argument list, a parenthesised fold and the parameter list";

// The tokens as a tree of bracket groups. A "<" opens a group only after a name isTemplate accepts.
std::vector<Node> tokenTree(const std::vector<Token>& tokens,
	const std::function<bool(std::string_view)>& isTemplate) {
	std::vector<Node> stack(1);
	const auto unbalanced = [] {
		return CompileError("the brackets of a template with a parameter pack are not read; put a comparison "
			"after a template's name in parentheses");
	};
	const auto opened = [&](TokenKind kind) { return stack.back().group && stack.back().is(kind); };
	const auto shut = [&](const Token& token) {
		Node done = std::move(stack.back());
		stack.pop_back();
		done.close = token;
		stack.back().children.push_back(std::move(done));
	};
	for (const Token& token: tokens) {
		if (token.kind == TokenKind::EndOfFile) {
			break;
		}
		if (token.kind == TokenKind::Greater && opened(TokenKind::Less)) {
			shut(token);
			continue;
		}
		if (token.kind == TokenKind::ShiftRight && opened(TokenKind::Less)) {
			Token half = token;
			half.kind = TokenKind::Greater;
			half.text = ">";
			shut(half);
			if (!opened(TokenKind::Less)) {
				throw unbalanced();
			}
			shut(half);
			continue;
		}
		Node node;
		node.token = token;
		const std::vector<Node>& before = stack.back().children;
		const bool angle = token.kind == TokenKind::Less && !before.empty() && before.back().identifier()
			&& isTemplate(before.back().token.text);
		if (angle || token.kind == TokenKind::LParen || token.kind == TokenKind::LBracket
			|| token.kind == TokenKind::LBrace) {
			node.group = true;
			stack.push_back(std::move(node));
			continue;
		}
		if (token.kind == TokenKind::RParen || token.kind == TokenKind::RBracket || token.kind == TokenKind::RBrace) {
			if (!opened(token.kind == TokenKind::RParen ? TokenKind::LParen
					: token.kind == TokenKind::RBracket ? TokenKind::LBracket : TokenKind::LBrace)) {
				throw unbalanced();
			}
			shut(token);
			continue;
		}
		stack.back().children.push_back(std::move(node));
	}
	if (stack.size() != 1) {
		throw unbalanced();
	}
	return std::move(stack.front().children);
}

bool isBinaryOperator(const Node& node) {
	if (node.group) {
		return false;
	}
	switch (node.token.kind) {
		case TokenKind::Plus: case TokenKind::Minus: case TokenKind::Star: case TokenKind::Slash:
		case TokenKind::Percent: case TokenKind::Ampersand: case TokenKind::Pipe: case TokenKind::Caret:
		case TokenKind::ShiftLeft: case TokenKind::ShiftRight: case TokenKind::AndAnd: case TokenKind::OrOr:
		case TokenKind::Equal: case TokenKind::NotEqual: case TokenKind::Less: case TokenKind::Greater:
		case TokenKind::LessEqual: case TokenKind::GreaterEqual: case TokenKind::Assign:
		case TokenKind::PlusAssign: case TokenKind::MinusAssign: case TokenKind::StarAssign:
		case TokenKind::SlashAssign: case TokenKind::PercentAssign: case TokenKind::AmpersandAssign:
		case TokenKind::PipeAssign: case TokenKind::CaretAssign: case TokenKind::ShiftLeftAssign:
		case TokenKind::ShiftRightAssign: case TokenKind::Comma: case TokenKind::Question: case TokenKind::Colon:
			return true;
		default:
			return false;
	}
}

bool controlKeyword(const Node* node) {
	return node && (node->word("if") || node->word("while") || node->word("for") || node->word("switch")
		|| node->word("constexpr"));
}

// Whether a "{" group after "before" is a braced list and not a block, which follows ")", ";", "}",
// "else" or "do", or holds statements.
bool bracedList(const Node& node, const Node* before) {
	return std::none_of(node.children.begin(), node.children.end(),
			[](const Node& child) { return child.is(TokenKind::Semicolon); })
		&& (!before || (!before->word("else") && !before->word("do") && !before->is(TokenKind::Semicolon)
			&& !(before->group && !before->is(TokenKind::Less) && !before->is(TokenKind::LBracket))));
}

// The parameter list of the function named "name" (qualified): the first "(" group after that name.
Node* parameterList(std::vector<Node>& nodes, const std::string& name) {
	const size_t tail = name.rfind("::");
	const std::string_view last = std::string_view(name).substr(tail == std::string::npos ? 0 : tail + 2);
	for (size_t i = 1; i < nodes.size(); ++i) {
		if (nodes[i].group && nodes[i].is(TokenKind::LParen) && nodes[i - 1].word(last)) {
			return &nodes[i];
		}
	}
	throw CompileError("the parameter list of \"" + name + "\", which has a parameter pack, is not found");
}

Token made(TokenKind kind, std::string_view text, const Token& at) {
	Token token;
	token.kind = kind;
	token.text = text;
	token.offset = at.offset;
	token.line = at.line;
	return token;
}

} // namespace

std::optional<size_t> functionPackPosition(const std::vector<Token>& tokens, const std::string& name) {
	// A declarator holds types, so every "<" after a name in it opens a list.
	std::vector<Node> nodes = tokenTree(tokens, [](std::string_view) { return true; });
	std::optional<size_t> found;
	size_t index = 0;
	for (const Node& node: parameterList(nodes, name)->children) {
		if (node.is(TokenKind::Comma) && !node.group) {
			if (found) {
				throw CompileError("a function parameter pack that is not the last parameter is not lowered, in \""
					+ name + "\"");
			}
			++index;
		} else if (node.is(TokenKind::Ellipsis)) {
			found = index;
		}
	}
	return found;
}

size_t packSizeFor(const FunctionTemplate& declaration, size_t given, size_t arguments) {
	const size_t fixed = declaration.parameters.size() - 1;
	const size_t explicitly = given > fixed ? given - fixed : 0;
	const size_t deduced = declaration.packAt && arguments > *declaration.packAt ? arguments - *declaration.packAt : 0;
	return std::max(explicitly, deduced);
}

} // namespace mslc
