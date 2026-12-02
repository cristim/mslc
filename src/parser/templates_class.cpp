#include "parser/internal.h"

namespace mslc {

static bool samePatternArgument(const ClassTemplate::PatternArgument& a, const ClassTemplate::PatternArgument& b) {
	if (a.isParameter || b.isParameter) {
		return a.isParameter == b.isParameter && a.parameter == b.parameter;
	}
	return a.fixed.isType == b.fixed.isType
		&& (a.fixed.isType ? sameTraitType(a.fixed.type, b.fixed.type) : a.fixed.value == b.fixed.value);
}

// "template <...> struct Name { ... };" at file scope. The body is kept as tokens: nothing in it means
// anything until the parameters are bound, so a template that is never named costs nothing, as in clang.
void Parser::parseClassTemplate(ClassTemplate& declaration, bool explicitSpecialization) {
	if (!atKeyword("struct")) {
		throw CompileError("a class or union template is not lowered; write it as a struct");
	}
	const size_t first = _position;
	advance();
	if (kind() != TokenKind::Identifier) {
		throw CompileError("expected the name of a class template, found " + std::string(tokenKindName(kind())));
	}
	declaration.spelled = std::string(advance().text);
	const std::string quoted = "the class template \"" + declaration.spelled + "\"";
	const std::string qualifiedName = qualify(declaration.spelled);
	const auto earlier = _classTemplates.find(qualifiedName);
	const bool specialization = at(TokenKind::Less);
	size_t patternEnd = 0;
	if (explicitSpecialization && !specialization) {
		throw CompileError("an explicit specialization of " + quoted + " has to name its arguments");
	}
	if (specialization) {
		if (earlier == _classTemplates.end()) {
			throw CompileError(quoted + " is specialized, and no class template of that name is declared above it");
		}
		advance();
		const std::vector<TemplateParameter>& own = declaration.parameters;
		std::vector<bool> deduced(own.size(), false);
		try {
			if (!at(TokenKind::Greater) && !at(TokenKind::ShiftRight)) {
				do {
					ClassTemplate::PatternArgument argument;
					const auto found = std::find_if(own.begin(), own.end(), [&](const TemplateParameter& parameter) {
						return kind() == TokenKind::Identifier && parameter.name == current().text;
					});
					const TokenKind after = lookahead().kind;
					if (found != own.end() && (after == TokenKind::Comma || after == TokenKind::Greater
						|| after == TokenKind::ShiftRight)) {
						argument.isParameter = true;
						argument.parameter = size_t(found - own.begin());
						deduced[argument.parameter] = true;
						advance();
					} else {
						argument.fixed = parseTemplateArgument();
					}
					declaration.pattern.push_back(std::move(argument));
				} while (match(TokenKind::Comma));
			}
			closeAngle(("to close the arguments of a specialization of " + quoted).c_str());
		} catch (const CompileError& error) {
			throw CompileError("a specialization pattern of " + quoted + " that is not a parameter, a concrete type or a "
				"constant is not lowered: " + error.what());
		}
		patternEnd = _position;
		const ClassTemplate& primary = *earlier->second;
		if (declaration.pattern.size() != primary.parameters.size()) {
			throw CompileError("a specialization of " + quoted + " names " + std::to_string(declaration.pattern.size())
				+ " arguments, and the template takes " + std::to_string(primary.parameters.size()));
		}
		for (size_t i = 0; i < declaration.pattern.size(); ++i) {
			const ClassTemplate::PatternArgument& argument = declaration.pattern[i];
			const bool isType = argument.isParameter ? own[argument.parameter].isType : argument.fixed.isType;
			if (isType != primary.parameters[i].isType) {
				throw CompileError("argument " + std::to_string(i + 1) + " of a specialization of " + quoted
					+ " has to be " + (primary.parameters[i].isType ? "a type" : "a constant"));
			}
		}
		for (size_t i = 0; i < own.size(); ++i) {
			if (!deduced[i]) {
				throw CompileError("the parameter \"" + own[i].name + "\" of a specialization of " + quoted
					+ " is not deducible from its arguments");
			}
		}
	}
	const bool forward = at(TokenKind::Semicolon);
	if (forward && specialization) {
		throw CompileError("a declaration of a specialization of " + quoted + " without its definition is not lowered");
	}
	if (forward) {
		advance();
		declaration.defined = false;
		declaration.tokens.clear();
	} else {
		if (!at(TokenKind::LBrace)) {
			throw CompileError("expected the body of " + quoted + "; a base list is not lowered");
		}
		skipBalanced(TokenKind::LBrace, TokenKind::RBrace);
		if (!at(TokenKind::Semicolon)) {
			throw CompileError("a declarator after the body of " + quoted + " is not lowered");
		}
		advance();
		declaration.tokens.assign(_tokens.begin() + first, _tokens.begin() + first + 2);
		declaration.tokens.insert(declaration.tokens.end(), _tokens.begin() + (specialization ? patternEnd : first + 2),
			_tokens.begin() + _position);
		declaration.tokens.emplace_back();
	}

	registerClassTemplate(declaration, specialization);
}

// Records a class template whose tokens are read: a primary, a forward declaration or a specialization of an
// earlier primary.
void Parser::registerClassTemplate(ClassTemplate& declaration, bool specialization) {
	const std::string quoted = "the class template \"" + declaration.spelled + "\"";
	const auto earlier = _classTemplates.find(qualify(declaration.spelled));
	declaration.name = qualify(declaration.spelled);
	declaration.namespacePath = _namespacePath;
	declaration.order = _functionOrder++;
	declaration.globalsBefore = _unit.globals.size();
	for (const auto& entry: _declared) {
		declaration.declaredBefore.insert(entry.first);
	}
	declaration.declaredBefore.insert(declaration.name);
	for (const Token& token: declaration.tokens) {
		if (token.kind == TokenKind::Identifier) {
			declaration.mentioned.insert(std::string(token.text));
		}
	}
	for (const TemplateParameter& parameter: declaration.parameters) {
		for (const Token& token: parameter.defaultTokens) {
			if (token.kind == TokenKind::Identifier) {
				declaration.mentioned.insert(std::string(token.text));
			}
		}
	}
	// A namespace alias the template names: "A::h(v)" with "namespace A = N;" reads N. Which alias a qualified or
	// directive-reached spelling means is not resolved, so every alias that exists at the definition under a name
	// the template mentions counts (one declared below the template cannot be named by it). A same-named alias in
	// an unrelated namespace is refused too (a documented over-refusal).
	for (const auto& alias: _namespaceAliases) {
		const size_t cut = alias.first.rfind("::");
		if (declaration.mentioned.count(cut == std::string::npos ? alias.first : alias.first.substr(cut + 2))) {
			declaration.aliasTargets.push_back(alias.second);
		}
	}
	declaration.usingsBefore = usingCount(_namespacePath, declaration.mentioned, declaration.aliasTargets);
	for (const std::string& name: declaration.mentioned) {
		declaration.usingDeclarationsBefore[name] = usingDeclarationsOf(name);
	}
	const std::string name = declaration.name;
	if (specialization) {
		for (const auto& other: earlier->second->specializations) {
			if (std::equal(other->pattern.begin(), other->pattern.end(), declaration.pattern.begin(), declaration.pattern.end(),
				samePatternArgument)) {
				throw CompileError("" + quoted + " is specialized twice with the same arguments");
			}
		}
		ClassTemplate primary = *earlier->second;
		primary.specializations.push_back(std::make_shared<const ClassTemplate>(std::move(declaration)));
		_classTemplates[name] = std::make_shared<const ClassTemplate>(std::move(primary));
		return;
	}
	if (earlier != _classTemplates.end() && !earlier->second->defined && declaration.defined) {
		// The definition of a forward-declared template keeps the specializations written between the two.
		declaration.specializations = earlier->second->specializations;
	} else if (earlier != _classTemplates.end() && !declaration.defined && !earlier->second->defined) {
		return;
	} else {
		declareName(declaration.name, "class template");
	}
	_classTemplates[name] = std::make_shared<const ClassTemplate>(std::move(declaration));
}

// "using Name = type;" after "template <...>": kept as the class template "struct Name { typedef type __alias; };",
// whose instance a use names with "::__alias" after it, so that arguments, defaults and the order of
// declarations behave as for any class template.
void Parser::parseAliasTemplate(ClassTemplate& declaration) {
	advance();
	if (kind() != TokenKind::Identifier) {
		throw CompileError("expected the name of an alias template, found " + std::string(tokenKindName(kind())));
	}
	const Token name = advance();
	declaration.spelled = std::string(name.text);
	expect(TokenKind::Assign, "after the name of an alias template");
	const size_t from = _position;
	while (!at(TokenKind::Semicolon)) {
		if (at(TokenKind::EndOfFile)) {
			throw CompileError("the alias template \"" + declaration.spelled + "\" is not terminated");
		}
		advance();
	}
	const auto punctuation = [](TokenKind kind, std::string_view text) {
		Token token;
		token.kind = kind;
		token.text = text;
		return token;
	};
	const auto word = [&](std::string_view text) { return punctuation(TokenKind::Identifier, text); };
	declaration.tokens = { word("struct"), name, punctuation(TokenKind::LBrace, "{"), word("typedef") };
	declaration.tokens.insert(declaration.tokens.end(), _tokens.begin() + from, _tokens.begin() + _position);
	for (const Token& token: { word(kAliasMember), punctuation(TokenKind::Semicolon, ";"),
		punctuation(TokenKind::RBrace, "}"), punctuation(TokenKind::Semicolon, ";"), Token() }) {
		declaration.tokens.push_back(token);
	}
	advance();
	declaration.alias = true;
	registerClassTemplate(declaration, false);
}

const ClassTemplate* Parser::classTemplateNamed(const std::vector<std::string>& parts, bool global) const {
	if (_classTemplates.empty()) {
		return nullptr;
	}
	std::string resolved;
	if (parts.size() == 1 && !global) {
		if (memberHidesName(parts[0])) {
			return nullptr;
		}
		if (const std::string* bound = blockName(parts[0]); bound && bound->empty()) {
			return nullptr;
		} else if (bound) {
			resolved = *bound;
		}
	}
	if (resolved.empty()) {
		QualifiedName name;
		name.parts = parts;
		name.global = global;
		try {
			resolved = resolveName(name);
		} catch (const CompileError&) {
			return nullptr;
		}
	}
	const auto found = _classTemplates.find(resolved);
	return found == _classTemplates.end() ? nullptr : found->second.get();
}

// "<" arguments ">" after the name of a class template, the "<" being the current token.
std::vector<TemplateArgument> Parser::parseClassTemplateArguments(const ClassTemplate& declaration) {
	expect(TokenKind::Less, "to open template arguments");
	std::vector<TemplateArgument> arguments;
	if (!at(TokenKind::Greater) && !at(TokenKind::ShiftRight)) {
		do {
			arguments.push_back(parseTemplateArgument());
		} while (match(TokenKind::Comma));
	}
	closeAngle(("to close the template arguments of \"" + declaration.name + "\"").c_str());
	return arguments;
}

// Makes each seed whose class template and argument structs exist and that is not made yet, in order, at the
// start of a declaration. The instance is read as if the program had spelled it here: the same order and
// the same refusals of a name or a using declaration the class template did not see.
void Parser::makeSeeds() {
	for (size_t i = 0; i < _seeds.size(); ++i) {
		if (_seeded[i]) {
			continue;
		}
		const ClassInstanceSeed& seed = _seeds[i];
		const auto found = _classTemplates.find(seed.className);
		if (found == _classTemplates.end()) {
			break;
		}
		bool known = true;
		for (const TemplateArgument& argument: seed.arguments) {
			known = known && (argument.isType ? argument.type.namedType.empty() || _unit.findStruct(argument.type.namedType)
				: true);
		}
		std::vector<TemplateArgument> unused;
		if (!known || (!found->second->defined && !selectSpecialization(*found->second, seed.arguments, unused))) {
			break;
		}
		_seeded[i] = true;
		try {
			instantiateClass(*found->second, seed.arguments);
		} catch (const CompileError& error) {
			throw ClassTemplateError(std::string("the instance \"") + seed.instance + "\", named by a function "
				"template: " + error.what());
		}
	}
}

std::shared_ptr<const ClassTemplate> Parser::selectSpecialization(const ClassTemplate& primary,
	const std::vector<TemplateArgument>& arguments, std::vector<TemplateArgument>& bound) const {
	std::shared_ptr<const ClassTemplate> best;
	size_t bestScore = 0;
	bool tie = false;
	for (const auto& candidate: primary.specializations) {
		std::vector<TemplateArgument> found(candidate->parameters.size());
		std::vector<bool> set(found.size(), false);
		bool matches = candidate->pattern.size() == arguments.size();
		size_t score = 0;
		for (size_t i = 0; matches && i < arguments.size(); ++i) {
			const ClassTemplate::PatternArgument& pattern = candidate->pattern[i];
			const TemplateArgument& argument = arguments[i];
			if (!pattern.isParameter) {
				++score;
				matches = pattern.fixed.isType == argument.isType
					&& (argument.isType ? sameTraitType(pattern.fixed.type, argument.type) : pattern.fixed.value == argument.value);
			} else if (!set[pattern.parameter]) {
				set[pattern.parameter] = true;
				found[pattern.parameter] = argument;
			} else {
				const TemplateArgument& previous = found[pattern.parameter];
				matches = previous.isType == argument.isType
					&& (argument.isType ? sameTraitType(previous.type, argument.type) : previous.value == argument.value);
			}
		}
		if (!matches) {
			continue;
		}
		if (best && score == bestScore) {
			tie = true;
		} else if (!best || score > bestScore) {
			best = candidate;
			bestScore = score;
			bound = std::move(found);
			tie = false;
		}
	}
	if (tie) {
		throw ClassTemplateError("two specializations of the class template \"" + primary.name + "\" match equally; "
			"mslc does not order partial specializations beyond how many arguments each fixes");
	}
	return best;
}

// The struct "Name<arguments>", declared as the template's tokens read with the arguments bound. It is
// an ordinary struct once declared: its fields and its member functions and constructors, which become
// helpers named after it, are read where the template is used, and each distinct argument list is one
// struct. A member function sees what the template's declaration sees: it counts as declared where the
// template is, so a function written after the template is not one it can call.
std::string Parser::instantiateClass(const ClassTemplate& primary, std::vector<TemplateArgument> arguments) {
	const std::string quoted = "the class template \"" + primary.name + "\"";
	const std::vector<TemplateParameter>& parameters = primary.parameters;
	if (arguments.size() > parameters.size()) {
		throw ClassTemplateError(quoted + " takes " + std::to_string(parameters.size()) + " arguments, and "
			+ std::to_string(arguments.size()) + " are given");
	}
	bool dependent = false;
	for (const TemplateArgument& argument: arguments) {
		if (argument.unbound) {
			throw DependentClassInstance("an instance of " + quoted + " that depends on a constant template parameter of a "
				"function template is not lowered yet");
		}
		dependent = dependent || (argument.isType && isDeductionMarker(argument.type));
	}
	if (dependent && arguments.size() < parameters.size()) {
		throw ClassTemplateError("an instance of " + quoted + " that depends on the parameters of a function "
			"template and leaves an argument to its default is not lowered yet");
	}

	// Saves what the binding of a parameter replaces, and puts it back.
	struct Bindings {
		Parser& parser;
		struct Saved {
			std::string key;
			std::optional<Type> type;
			std::optional<EnumConstant> constant;
		};
		std::vector<Saved> saved;
		Bindings(Parser& owner, const std::vector<TemplateParameter>& parameters): parser(owner) {
			for (const TemplateParameter& parameter: parameters) {
				Saved entry;
				entry.key = "<template " + parameter.name + ">";
				if (const auto type = parser._typedefs.find(entry.key); type != parser._typedefs.end()) {
					entry.type = type->second;
				}
				if (const auto constant = parser._enumConstants.find(entry.key); constant != parser._enumConstants.end()) {
					entry.constant = constant->second;
				}
				saved.push_back(std::move(entry));
			}
		}
		~Bindings() {
			for (const Saved& entry: saved) {
				entry.type ? void(parser._typedefs[entry.key] = *entry.type) : void(parser._typedefs.erase(entry.key));
				entry.constant ? void(parser._enumConstants[entry.key] = *entry.constant)
					: void(parser._enumConstants.erase(entry.key));
			}
		}
	};
	struct Guard {
		Parser& parser;
		Context saved;
		Guard(Parser& owner, Context&& next): parser(owner), saved(std::move(next)) { parser.swapContext(saved); }
		~Guard() { parser.swapContext(saved); }
	};

	struct Defined {
		Parser& parser;
		const std::set<std::string>* saved;
		Defined(Parser& owner, const std::set<std::string>* names): parser(owner), saved(owner._definedNames) {
			parser._definedNames = names;
		}
		~Defined() { parser._definedNames = saved; }
	};
	const auto fresh = [&](std::vector<Token> tokens) {
		Context next;
		next.tokens = std::move(tokens);
		reserveSplits(next.tokens);
		next.namespacePath = primary.namespacePath;
		next.blocks.emplace_back();
		return next;
	};

	try {
		for (size_t index = arguments.size(); index < parameters.size(); ++index) {
			const TemplateParameter& parameter = parameters[index];
			if (!parameter.hasDefault) {
				throw CompileError("too few template arguments for " + quoted + ": \"" + parameter.name
					+ "\" has no default");
			}
			// Only the parameters before this one are in scope.
			const Bindings bindings(*this, parameters);
			const Defined defined(*this, &primary.declaredBefore);
			const Guard guard(*this, fresh(parameter.defaultTokens));
			bindParameters(primary.name, std::vector<TemplateParameter>(parameters.begin(), parameters.begin() + index),
				arguments);
			TemplateArgument argument;
			argument.isType = parameter.isType;
			if (parameter.isType) {
				argument.type = parseType();
				if (argument.type.isPointer || argument.type.arrayLength || argument.type.resource != ResourceKind::None
					|| !argument.type.enumName.empty() || argument.type.addressSpace != AddressSpace::None
					|| argument.type.isVolatile) {
					throw CompileError("a default that is a pointer, an array, a resource, an enum, volatile or in "
						"an address space is not lowered");
				}
			} else {
				const ExpressionPtr value = parseAssignment();
				argument.value = value->kind == ExpressionKind::BoolLiteral ? (value->boolValue ? 1 : 0)
					: evaluateConstant(*value, false);
			}
			if (!at(TokenKind::EndOfFile)) {
				throw CompileError("unexpected \"" + std::string(current().text) + "\" in a default argument");
			}
			if (argument.isType && isDeductionMarker(argument.type)) {
				throw CompileError("a default that depends on a function template parameter is not lowered yet");
			}
			arguments.push_back(std::move(argument));
		}
	} catch (const CompileError& error) {
		throw ClassTemplateError("in " + quoted + " (declared at line " + std::to_string(primary.line) + "): "
			+ error.what());
	}

	// "::" separates a struct's namespace from its members everywhere, so an argument's own is not spelled.
	std::string key;
	for (size_t i = 0; i < arguments.size(); ++i) {
		const TemplateArgument& argument = arguments[i];
		std::string text = argument.isType ? typeName(argument.type)
			: std::to_string(argument.value);
		for (size_t at = text.find("::"); at != std::string::npos; at = text.find("::", at + 1)) {
			text.replace(at, 2, "$");
		}
		key += (i ? "," : "") + text;
	}
	const std::string spelled = primary.spelled + "<" + key + ">";
	const std::string instance = primary.name.substr(0, primary.name.size() - primary.spelled.size()) + spelled;
	if (dependent) {
		// While a function template's signature is read to deduce its parameters, an instance over one of them
		// is a marker type, like the parameter itself; deduction matches an argument's struct against what it
		// records. No struct is made.
		Type marker;
		marker.namedType = "<" + instance + ">";
		_typedefs[instance] = marker;
		_declared[instance] = "typedef";
		_dependentInstances[marker.namedType] = DependentInstance { primary.name, arguments };
		return instance;
	}
	std::vector<TemplateArgument> bound = arguments;
	const std::shared_ptr<const ClassTemplate> chosen = selectSpecialization(primary, arguments, bound);
	if (!chosen && !primary.defined) {
		throw ClassTemplateError(quoted + " is declared and not defined, and no specialization matches \"" + spelled + "\"");
	}
	const ClassTemplate& declaration = chosen ? *chosen : primary;
	if (_unit.findStruct(instance) || _classInProgress.count(instance)) {
		return instance;
	}
	if (_frozenClasses) {
		if (_seedKeys.count(instance)) {
			throw ClassTemplateError("the instance \"" + instance + "\" of " + quoted + " is named inside a function "
				"template, but its argument types are declared after the template; declare them above it");
		}
		throw NeedClassInstance({ primary.name, arguments, instance });
	}
	// clang reads a name from the definition, and a function again by argument-dependent lookup where the
	// instance is made. Neither is modelled for what was declared after the template, so a program that
	// could tell the two apart is refused rather than given another function's or constant's value.
	if (usingCount(declaration.namespacePath, declaration.mentioned, declaration.aliasTargets) != declaration.usingsBefore) {
		throw ClassTemplateError("a using declaration or directive is made after " + quoted + " in a scope it reads "
			"names from; write it above the template");
	}
	{
		// An unqualified call that is not a member call or a declarator (a member of this is one too) of a name the file declares
		// a function of above the template (a library function is not found this way). Whether anything of that
		// name comes later is known only at the end of the file.
		for (size_t i = 0; i + 1 < declaration.tokens.size(); ++i) {
			if (declaration.tokens[i].kind != TokenKind::Identifier || declaration.tokens[i + 1].kind != TokenKind::LParen
				|| (i > 0 && declaration.tokens[i - 1].kind == TokenKind::Identifier
					&& !std::set<std::string_view>{ "return", "else", "case", "do", "throw", "sizeof", "new" }.count(declaration.tokens[i - 1].text))
				|| (i > 0 && (declaration.tokens[i - 1].kind == TokenKind::Dot || declaration.tokens[i - 1].kind == TokenKind::Arrow
					|| declaration.tokens[i - 1].kind == TokenKind::ColonColon))) {
				continue;
			}
			const std::string call(declaration.tokens[i].text);
			bool declaredAbove = false;
			for (const std::string& key: declaration.declaredBefore) {
				const auto kind = _declared.find(key);
				declaredAbove = declaredAbove || (kind != _declared.end() && kind->second == "function"
					&& unqualifiedName(key) == call);
			}
			if (declaredAbove) {
				_adlChecks.push_back({ declaration.name, declaration.order, call });
			}
		}
	}
	// Apple stops at 1024.
	if (_classDepth >= 64) {
		throw ClassTemplateError("the instantiation of " + quoted + " nests deeper than 64 levels, at \"" + instance + "\"");
	}

	_spellings->push_back(spelled);
	const std::string_view view = _spellings->back();
	std::vector<Token> tokens = declaration.tokens;
	tokens[1].text = view;
	// The name inside the body means the instance (the injected class name), and is what a constructor is
	// declared by.
	for (size_t i = 2; i + 1 < tokens.size(); ++i) {
		const TokenKind before = tokens[i - 1].kind;
		if (tokens[i].kind == TokenKind::Identifier && tokens[i].text == declaration.spelled
			&& before != TokenKind::Dot && before != TokenKind::Arrow && before != TokenKind::ColonColon
			&& tokens[i + 1].kind != TokenKind::Less) {
			tokens[i].text = view;
		}
	}

	const size_t helpersBefore = _unit.helpers.size();
	const size_t templatesBefore = _unit.templates.size();
	const size_t orderBefore = _functionOrder;
	_classInProgress.insert(instance);
	++_classDepth;
	struct Done {
		Parser& parser;
		const std::string& instance;
		~Done() {
			--parser._classDepth;
			parser._classInProgress.erase(instance);
		}
	} done { *this, instance };
	try {
		const Bindings bindings(*this, declaration.parameters);
		const Defined defined(*this, &declaration.declaredBefore);
		const Guard guard(*this, fresh(std::move(tokens)));
		bindParameters(declaration.name, declaration.parameters, bound);
		parseDeclaration();
		if (!at(TokenKind::EndOfFile)) {
			throw CompileError("unexpected \"" + std::string(current().text) + "\" after the template's struct");
		}
	} catch (const CompileError& error) {
		throw ClassTemplateError("in " + quoted + " (declared at line " + std::to_string(declaration.line)
			+ "), instantiated as \"" + spelled + "\": " + error.what());
	}
	_functionOrder = orderBefore;
	if (!_unit.findStruct(instance)) {
		throw ClassTemplateError("the instance \"" + instance + "\" of " + quoted + " did not declare a struct");
	}
	for (StructDecl& made: _unit.structs) {
		if (made.name == instance) {
			made.classTemplate = declaration.name;
			made.classArguments = arguments;
		}
	}
	for (size_t i = helpersBefore; i < _unit.helpers.size(); ++i) {
		// A nested instance's helpers were stamped with their own template's order when it was made.
		if (!_instanceHelpers.insert(i).second) {
			continue;
		}
		FunctionDecl& member = _unit.helpers[i];
		member.isLocal = true;
		// A specialization is ordered with its primary, whichever instance made a callee.
		member.order = primary.order;
		member.globalsBefore = declaration.globalsBefore;
	}
	// A member function template of the instance is declared where the class template is, and reads the
	// class template's parameters as the instance bound them.
	for (size_t i = templatesBefore; i < _unit.templates.size(); ++i) {
		FunctionTemplate& member = _unit.templates[i];
		if (member.memberOf == instance) {
			member.order = member.bodyOrder = primary.order;
			member.globalsBefore = declaration.globalsBefore;
			member.ownerTemplate = chosen ? chosen : _classTemplates.at(declaration.name);
			member.ownerArguments = bound;
		}
	}
	return instance;
}

// The name in the standard library's namespace that a resolved name denotes, or none when the
// file declares its own: an unqualified name is resolved as spelled, so a local or a declaration
// of that spelling hides the library's.
std::string Parser::libraryName(const std::string& resolved) const {
	if (resolved.rfind("metal::", 0) == 0) {
		return resolved.substr(7);
	}
	if (resolved.find("::") == std::string::npos && kindsOf(resolved).empty() && !isLocal(resolved)
		&& !memberHidesName(resolved)) {
		return resolved;
	}
	return std::string();
}
// numeric_limits<T>::min(), max(), lowest(), epsilon() and infinity() of a scalar T, as a constant T(value), with
// the values C++ gives them ([numeric.limits.members]): min() of a floating-point type is its least positive normal
// value. Only a spelling whose last name is numeric_limits and is followed by "<" is resolved.
ExpressionPtr Parser::tryParseNumericLimit() {
	if (kind() != TokenKind::Identifier && !at(TokenKind::ColonColon)) {
		return nullptr;
	}
	size_t last = at(TokenKind::ColonColon) ? 1 : 0;
	while (lookahead(last).kind == TokenKind::Identifier && lookahead(last + 1).kind == TokenKind::ColonColon) {
		last += 2;
	}
	if (lookahead(last).kind != TokenKind::Identifier || lookahead(last).text != "numeric_limits"
		|| lookahead(last + 1).kind != TokenKind::Less) {
		return nullptr;
	}
	if (kind() == TokenKind::Identifier && lookahead().kind != TokenKind::ColonColon
		&& (isLocal("numeric_limits") || memberHidesName("numeric_limits"))) {
		return nullptr;
	}
	size_t nameTokens = 0;
	if (libraryName(peekResolved(nameTokens)) != "numeric_limits") {
		return nullptr;
	}
	const size_t atLine = line();
	for (size_t i = 0; i < nameTokens; ++i) {
		advance();
	}
	expect(TokenKind::Less, "after \"numeric_limits\"");
	Type type;
	{
		const RestoreFlag noGreater(_noGreater, true);
		type = parseType();
	}
	closeAngle("to close \"numeric_limits<\"");
	expect(TokenKind::ColonColon, "after \"numeric_limits<...>\"");
	if (kind() != TokenKind::Identifier) {
		throw CompileError("expected a member of numeric_limits after \"numeric_limits<...>::\"");
	}
	const std::string member(advance().text);
	if (isDeductionMarker(type)) {
		throw DependentTrait("numeric_limits depends on a type that is not deduced yet");
	}
	const bool lowered = member == "min" || member == "max" || member == "lowest" || member == "epsilon"
		|| member == "infinity";
	if (!lowered) {
		throw CompileError("numeric_limits<...>::" + member + " is not lowered yet; mslc lowers min(), max(), "
			"lowest(), epsilon() and infinity()");
	}
	expect(TokenKind::LParen, ("after \"numeric_limits<...>::" + member + "\"").c_str());
	expect(TokenKind::RParen, ("to close \"numeric_limits<...>::" + member + "(\"").c_str());
	if (type.isPointer || type.arrayLength || type.resource != ResourceKind::None || type.isAtomic
		|| !type.namedType.empty() || !type.enumName.empty() || type.isMatrix() || type.vectorWidth > 0
		|| type.scalar == ScalarKind::Void) {
		throw CompileError("numeric_limits of " + typeName(type) + " is not lowered; mslc takes a scalar "
			"integer, bool or floating-point type");
	}

	auto literal = std::make_unique<Expression>();
	literal->line = atLine;
	const ScalarKind scalar = type.scalar;
	const bool floating = scalar == ScalarKind::Half || scalar == ScalarKind::Float || scalar == ScalarKind::Double;
	if (scalar == ScalarKind::Bool) {
		if (member == "epsilon" || member == "infinity") {
			throw CompileError("numeric_limits<bool>::" + member + "() is false; it is not lowered");
		}
		literal->kind = ExpressionKind::BoolLiteral;
		literal->boolValue = member == "max";
		return literal;
	}
	if (scalar == ScalarKind::Double) {
		throw CompileError("numeric_limits<double> is not lowered yet; mslc has no double literal to hold its values");
	}
	if (floating) {
		const int mantissa = scalar == ScalarKind::Half ? 10 : scalar == ScalarKind::Float ? 23 : 52;
		const int maxExponent = scalar == ScalarKind::Half ? 15 : scalar == ScalarKind::Float ? 127 : 1023;
		const double largest = std::ldexp(2.0 - std::ldexp(1.0, -mantissa), maxExponent);
		literal->kind = ExpressionKind::FloatLiteral;
		literal->floatIsHalf = scalar == ScalarKind::Half;
		literal->floatValue = member == "max" ? largest : member == "lowest" ? -largest
			: member == "min" ? std::ldexp(1.0, 1 - maxExponent) : member == "epsilon" ? std::ldexp(1.0, -mantissa)
			: std::numeric_limits<double>::infinity();
	} else {
		if (member == "epsilon" || member == "infinity") {
			throw CompileError("numeric_limits<" + typeName(type) + ">::" + member + "() is zero for an integer "
				"type; it is not lowered");
		}
		const bool isSigned = scalar == ScalarKind::Char || scalar == ScalarKind::Short || scalar == ScalarKind::Int
			|| scalar == ScalarKind::Long;
		const int bits = scalar == ScalarKind::Char || scalar == ScalarKind::UChar ? 8
			: scalar == ScalarKind::Short || scalar == ScalarKind::UShort ? 16
			: scalar == ScalarKind::Int || scalar == ScalarKind::UInt ? 32 : 64;
		const bool high = member == "max";
		uint64_t value = 0;
		if (isSigned) {
			const int64_t extreme = bits == 64 ? (high ? INT64_MAX : INT64_MIN)
				: (high ? (int64_t(1) << (bits - 1)) - 1 : -(int64_t(1) << (bits - 1)));
			value = static_cast<uint64_t>(extreme);
		} else {
			value = high ? (bits == 64 ? UINT64_MAX : (uint64_t(1) << bits) - 1) : 0;
		}
		// A limit of a type up to 32 bits is an int or uint literal holding its bits, so it needs no 64-bit
		// integers and can take part in a function constant's initialiser.
		literal->kind = ExpressionKind::IntLiteral;
		literal->intValue = bits == 64 ? value : static_cast<uint32_t>(value);
		literal->intKind = bits == 64 ? (isSigned ? ScalarKind::Long : ScalarKind::ULong)
			: (isSigned ? ScalarKind::Int : ScalarKind::UInt);
	}
	auto expression = std::make_unique<Expression>();
	expression->kind = ExpressionKind::Construct;
	expression->line = atLine;
	Type result = type;
	result.isConst = false;
	result.isVolatile = false;
	result.addressSpace = AddressSpace::None;
	expression->constructType = result;
	expression->arguments.push_back(std::move(literal));
	measure(*expression);
	return expression;
}


// "is_same<A, B>::value", "is_same_v<A, B>" and the other one- and two-type predicates, as a bool.
ExpressionPtr Parser::tryParseTraitValue() {
	if (kind() != TokenKind::Identifier && !at(TokenKind::ColonColon)) {
		return nullptr;
	}
	// Only a spelling that ends in "is_...<" is resolved: resolving every identifier here would throw
	// for a function name that is ambiguous until its arguments choose the overload.
	const auto tokenAt = [&](size_t offset) -> const Token& {
		return _tokens[std::min(_position + offset, _tokens.size() - 1)];
	};
	size_t end = at(TokenKind::ColonColon) ? 1 : 0;
	while (tokenAt(end + 1).kind == TokenKind::ColonColon && tokenAt(end + 2).kind == TokenKind::Identifier) {
		end += 2;
	}
	if (tokenAt(end).kind != TokenKind::Identifier || tokenAt(end).text.rfind("is_", 0) != 0
		|| tokenAt(end + 1).kind != TokenKind::Less) {
		return nullptr;
	}
	size_t nameTokens = 0;
	std::string name = peekResolved(nameTokens);
	name = libraryName(name);
	if (name.rfind("is_", 0) != 0 || lookahead(nameTokens).kind != TokenKind::Less) {
		return nullptr;
	}
	const bool variable = name.size() > 2 && name.compare(name.size() - 2, 2, "_v") == 0;
	const std::string trait = variable ? name.substr(0, name.size() - 2) : name;
	static const std::set<std::string> kTraits = { "is_same", "is_floating_point", "is_integral", "is_arithmetic",
		"is_signed", "is_unsigned", "is_scalar", "is_vector", "is_class", "is_enum", "is_const" };
	if (!kTraits.count(trait)) {
		throw CompileError("the trait \"" + trait + "\" is not lowered; mslc folds is_same, is_floating_point, "
			"is_integral, is_arithmetic, is_signed, is_unsigned, is_scalar, is_vector, is_class, is_enum and is_const");
	}
	const size_t startLine = line();
	for (size_t i = 0; i < nameTokens; ++i) {
		advance();
	}
	advance();
	std::vector<Type> operands;
	const size_t wanted = trait == "is_same" ? 2 : 1;
	for (;;) {
		operands.push_back(parseType());
		if (operands.size() < wanted) {
			expect(TokenKind::Comma, ("between the types of \"" + trait + "\"").c_str());
			continue;
		}
		break;
	}
	closeAngle(("to close the types of \"" + trait + "\"").c_str());
	if (!variable) {
		expect(TokenKind::ColonColon, ("after \"" + trait + "<...>\"").c_str());
		if (!atKeyword("value")) {
			throw CompileError("expected \"value\" after \"" + trait + "<...>::\"");
		}
		advance();
	}
	auto expression = std::make_unique<Expression>();
	expression->kind = ExpressionKind::BoolLiteral;
	expression->line = startLine;
	try {
		expression->boolValue = traitHolds(trait, operands, _unit);
	} catch (const DependentTrait&) {
		if (!_inEnableIf) {
			throw;
		}
		_dependentCondition = true;
		expression->boolValue = true;
	}
	return expression;
}

// static_assert(condition) or static_assert(condition, "message"), the keyword consumed ([dcl.pre]): the condition is
// an integral constant expression, checked where it is read. A function template's body is read once per instance,
// with its arguments bound, so each instance checks its own; a false one is an error naming the message.
// In a statement (inStatement), two checks are left to the statement's lowering, and returned as the error that
// lowering it is: one in a member function of a class template's instance, whose body is instantiated only where
// the function is used ([temp.inst]) although mslc reads it with the class, and a condition the evaluator cannot
// fold, so a function never lowered is not refused for it.
std::string Parser::parseStaticAssert(bool inStatement) {
	const size_t assertLine = line();
	expect(TokenKind::LParen, "after \"static_assert\"");
	const ExpressionPtr condition = parseConditional();
	std::string message;
	if (match(TokenKind::Comma)) {
		if (!at(TokenKind::StringLiteral)) {
			throw CompileError("the message of a static_assert has to be a string literal");
		}
		// Adjacent literals are one string ([lex.string]).
		while (at(TokenKind::StringLiteral)) {
			std::string_view text = current().text;
			if (text.size() >= 2 && text.front() == '"' && text.back() == '"') {
				text = text.substr(1, text.size() - 2);
			}
			// The simple escapes are read as the characters they stand for ([lex.ccon]); any other is kept as spelled.
			for (size_t i = 0; i < text.size(); ++i) {
				if (text[i] != '\\' || i + 1 == text.size()) {
					message += text[i];
					continue;
				}
				const char escaped = text[++i];
				switch (escaped) {
					case 'n': message += '\n'; break;
					case 't': message += '\t'; break;
					case '"': case '\'': case '\\': case '?': message += escaped; break;
					default: message += '\\'; message += escaped; break;
				}
			}
			advance();
		}
	}
	std::string failure;
	try {
		if (evaluateConstant(*condition, false) == 0) {
			failure = "static assertion failed" + (message.empty() ? std::string() : ": " + message)
				+ " (line " + std::to_string(assertLine) + ")";
		}
	} catch (const CompileError& error) {
		// Only the evaluator's own refusal: a subclass carries something its catcher acts on.
		if (!inStatement || typeid(error) != typeid(CompileError)) {
			throw;
		}
		failure = error.what();
	}
	const bool deferred = inStatement && (!_classInProgress.empty() || failure.rfind("static assertion failed", 0) != 0);
	if (!failure.empty() && !deferred) {
		throw CompileError(failure);
	}
	expect(TokenKind::RParen, "to close \"static_assert(\"");
	expect(TokenKind::Semicolon, "after \"static_assert(...)\"");
	return failure;
}
// QUIRK: Metal's make_signed and make_unsigned map an integer scalar, vector or packed vector to the same shape of
// the other signedness (make_signed of uchar is signed char, and of char is char, which mslc does not tell apart
// from signed char), and drop const and volatile, where C++ keeps them.
// make_unsigned keeps a bool and refuses a floating-point type; make_signed keeps a floating-point type and refuses a
// bool. C++ refuses bool and floating-point in both. The MSL specification lists the traits but not these cases.
// Evidence: black-box observation of Apple's compiler with static_assert(is_same_v<...>) (tier 2; metal 32023.883,
// macOS 26), which reports "no type named 'type' in 'metal::_make_unsigned_impl<float>'" for the refused ones.
// Test: probes trait_make_signed_unsigned and trait_make_*_rejected.
static void changeSignedness(bool toSigned, const Type& operand, Type& result) {
	const std::string name = toSigned ? "make_signed" : "make_unsigned";
	if (operand.matrixColumns || !operand.namedType.empty() || !operand.enumName.empty()) {
		throw CompileError(name + " of " + typeName(operand) + " is not lowered: it takes an integer, bool or "
			"floating-point scalar or vector");
	}
	switch (operand.scalar) {
		case ScalarKind::Char: case ScalarKind::UChar: result.scalar = toSigned ? ScalarKind::Char : ScalarKind::UChar; break;
		case ScalarKind::Short: case ScalarKind::UShort: result.scalar = toSigned ? ScalarKind::Short : ScalarKind::UShort; break;
		case ScalarKind::Int: case ScalarKind::UInt: result.scalar = toSigned ? ScalarKind::Int : ScalarKind::UInt; break;
		case ScalarKind::Long: case ScalarKind::ULong: result.scalar = toSigned ? ScalarKind::Long : ScalarKind::ULong; break;
		case ScalarKind::Bool:
			if (toSigned) {
				throw CompileError("make_signed of bool has no type");
			}
			break;
		case ScalarKind::Half: case ScalarKind::Float: case ScalarKind::Double:
			if (!toSigned) {
				throw CompileError("make_unsigned of the floating-point type " + typeName(operand) + " has no type");
			}
			break;
		case ScalarKind::Void:
			throw CompileError(name + " of void has no type");
	}
}

// enable_if, make_scalar, make_signed, make_unsigned and conditional, or the _t alias of one, the name consumed and
// "<" next. conditional<B, T, F> is T where the constant B holds and F where it does not ([meta.trans.other]).

// enable_if, enable_if_t, make_scalar and make_scalar_t, the name consumed and "<" next.
void Parser::parseTraitType(const std::string& name, Type& type) {
	const bool alias = name.size() > 2 && name.compare(name.size() - 2, 2, "_t") == 0;
	const bool enableIf = name.rfind("enable_if", 0) == 0;
	expect(TokenKind::Less, ("after \"" + name + "\"").c_str());
	Type result;
	if (enableIf) {
		bool holds = false;
		{
			const RestoreFlag noGreater(_noGreater, true);
			const RestoreFlag inside(_inEnableIf, true);
			const RestoreFlag dependent(_dependentCondition, false);
			const ExpressionPtr condition = parseConditional();
			// A condition that names a type parameter being deduced holds for now: the instance's own
			// signature is read again with the type, and that read decides.
			holds = _dependentCondition || evaluateConstant(*condition, false) != 0;
		}
		result.scalar = ScalarKind::Void;
		if (match(TokenKind::Comma)) {
			result = parseType();
		}
		closeAngle(("to close \"" + name + "<\"").c_str());
		if (!holds) {
			throw SubstitutionFailure("enable_if is not satisfied");
		}
	} else if (name.rfind("conditional", 0) == 0) {
		bool holds = false;
		bool waits = false;
		{
			const RestoreFlag noGreater(_noGreater, true);
			const RestoreFlag dependent(_dependentCondition, false);
			const ExpressionPtr condition = parseConditional();
			waits = _dependentCondition;
			if (waits && !_inEnableIf) {
				throw DependentTrait("conditional depends on a type that is not deduced yet");
			}
			// A condition read before T is deduced, inside an enable_if, holds for now: the instance's signature
			// is read again with the type, and that read decides.
			holds = waits || (condition->kind == ExpressionKind::BoolLiteral ? condition->boolValue
				: evaluateConstant(*condition, false) != 0);
		}
		if (waits) {
			_dependentCondition = true;
		}
		expect(TokenKind::Comma, ("after the condition of \"" + name + "<\"").c_str());
		const Type chosen = parseType();
		expect(TokenKind::Comma, ("between the types of \"" + name + "<\"").c_str());
		const Type other = parseType();
		closeAngle(("to close \"" + name + "<\"").c_str());
		for (const Type* operand: { &chosen, &other }) {
			if (operand->isPointer || operand->arrayLength || operand->resource != ResourceKind::None
				|| operand->isAtomic || operand->addressSpace != AddressSpace::None) {
				throw CompileError(name + " of a pointer, array, texture, sampler, atomic or address-space-qualified "
					"type is not lowered");
			}
		}
		result = holds ? chosen : other;
	} else {
		const Type operand = parseType();
		closeAngle(("to close \"" + name + "<\"").c_str());
		if (isDeductionMarker(operand)) {
			if (!_inEnableIf) {
				throw DependentTrait(name + " depends on a type that is not deduced yet");
			}
			type = operand;
			if (!alias) {
				expect(TokenKind::ColonColon, ("after \"" + name + "<...>\"").c_str());
				if (!atKeyword("type")) {
					throw CompileError("expected \"type\" after \"" + name + "<...>::\"");
				}
				advance();
			}
			return;
		}
		const std::string trait = alias ? name.substr(0, name.size() - 2) : name;
		if (operand.isPointer || operand.arrayLength || operand.resource != ResourceKind::None || operand.isAtomic
			|| operand.addressSpace != AddressSpace::None) {
			throw CompileError(trait + " of a pointer, array, texture, sampler, atomic or address-space-qualified "
				"type is not lowered");
		}
		result = operand;
		result.isConst = false;
		if (trait != "make_scalar") {
			result.isVolatile = false;
		}
		if (trait == "make_scalar") {
			if (result.matrixColumns == 0 && result.namedType.empty() && result.enumName.empty()) {
				result.vectorWidth = 0;
				result.isPacked = false;
			}
		} else {
			changeSignedness(trait == "make_signed", operand, result);
		}
	}
	if (!alias) {
		expect(TokenKind::ColonColon, ("after \"" + name + "<...>\"").c_str());
		if (!atKeyword("type")) {
			throw CompileError("expected \"type\" after \"" + name + "<...>::\"");
		}
		advance();
	}
	const Type qualifiers = type;
	type = result;
	type.isConst = type.isConst || qualifiers.isConst;
	type.isConstexpr = qualifiers.isConstexpr;
	type.addressSpace = qualifiers.addressSpace;
}

} // namespace mslc
