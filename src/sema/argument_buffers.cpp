#include "sema/emitter.h"

#include "layout.h"

namespace mslc {

// An argument buffer is a struct with a texture or sampler member or one carrying [[id]] (the MSL
// specification, 2.13). A struct of thread pointers to textures and samplers is not one: it is a set of
// names (resource_structs.cpp).
static bool isArgumentBufferStruct(const StructDecl& decl) {
	for (const StructField& field: decl.fields) {
		if ((field.type.resource != ResourceKind::None && !field.type.isPointer) || field.attributes.id) {
			return true;
		}
	}
	return false;
}

void requireNoResourceMembers(const StructDecl& decl) {
	for (const StructField& field: decl.fields) {
		if (field.type.resource != ResourceKind::None && !field.type.isPointer) {
			throw CompileError("the member \"" + field.name + "\" of \"" + decl.name + "\" is a "
				+ typeName(field.type) + ", which has no memory layout; a struct of textures and samplers is "
				"lowered only as an argument buffer parameter (constant or device S& s)");
		}
		if (field.attributes.bufferIndex || field.attributes.textureIndex || field.attributes.samplerIndex) {
			throw CompileError("the member \"" + field.name + "\" of \"" + decl.name + "\" has [[buffer]], [[texture]] "
				"or [[sampler]], which mslc lowers only in a struct passed to a function by value");
		}
	}
}

const StructDecl* Emitter::argumentBufferStructOf(const Type& type) const {
	if (type.namedType.empty()) {
		return nullptr;
	}
	const StructDecl* decl = _unit.findStruct(type.namedType);
	return decl && isArgumentBufferStruct(*decl) ? decl : nullptr;
}

// A parameter that is an argument buffer: flattened, so that each member is a binding of its own and the
// shader never reads the buffer's memory. Textures and samplers are declared with the other resources
// (declareArgumentBufferResources); a pointer member is a member of the binding-0 address block, as a pointer
// parameter of the same name would be.
void Emitter::declareArgumentBuffer(const Parameter& parameter, size_t index, uint32_t metalIndex) {
	const StructDecl& decl = *argumentBufferStructOf(parameter.type);
	const std::string what = "argument buffer \"" + parameter.name + "\" (" + decl.name + ")";
	if (parameter.type.isPointer) {
		throw CompileError(what + " is passed as a pointer, which indexes an array of argument buffers; mslc "
			"lowers one argument buffer taken by reference (constant " + decl.name + "& or device "
			+ decl.name + "&)");
	}
	if (!parameter.isReference) {
		throw CompileError(what + " is taken by value; an argument buffer is taken by reference in the constant "
			"or device address space");
	}
	if (parameter.type.addressSpace != AddressSpace::Constant && parameter.type.addressSpace != AddressSpace::Device) {
		throw CompileError(what + " has to be in the constant or device address space");
	}
	const ParameterAttributes& attributes = parameter.attributes;
	if (attributes.stageIn || attributes.builtin || attributes.colorIndex || attributes.textureIndex
		|| attributes.samplerIndex || attributes.threadgroupIndex) {
		throw CompileError(what + " takes [[buffer(n)]] only");
	}

	ArgumentBuffer buffer;
	buffer.parameter = &parameter;
	buffer.index = index;
	buffer.metalIndex = metalIndex;
	int64_t previousMax = -1;
	for (const StructField& field: decl.fields) {
		const Type& type = field.type;
		const std::string member = "the member \"" + field.name + "\" of " + what;
		if (field.attributes.bufferIndex || field.attributes.textureIndex || field.attributes.samplerIndex) {
			throw CompileError(member + " has [[buffer]], [[texture]] or [[sampler]]; an argument buffer numbers its "
				"members with [[id(n)]]");
		}
		if (type.resource != ResourceKind::None) {
			if (type.isPointer) {
				throw CompileError(member + " is a pointer to a " + typeName(type) + ", which an argument buffer "
					"does not hold; declare the texture or sampler itself");
			}
			if (!type.isTexture() && type.resource != ResourceKind::Sampler) {
				throw CompileError(member + " is a " + typeName(type) + ", which mslc does not lower in an "
					"argument buffer; it takes textures, samplers and pointers");
			}
		} else if (type.isPointer) {
			if (type.addressSpace != AddressSpace::Device && type.addressSpace != AddressSpace::Constant) {
				throw CompileError(member + " is a pointer that is not in the device or constant address space");
			}
			if (const StructDecl* pointee = argumentBufferStructOf(type); pointee && !type.namedType.empty()) {
				throw CompileError(member + " is a pointer to an argument buffer (" + pointee->name
					+ "), which is not lowered");
			}
		} else if (!type.namedType.empty() && argumentBufferStructOf(type)) {
			throw CompileError(member + " is an argument buffer nested in an argument buffer, which is not lowered");
		} else {
			throw CompileError(member + " is a " + typeName(type) + ", a data member. Flattening gives it no "
				"binding, so mslc lowers textures, samplers and pointers in an argument buffer");
		}
		if (type.arrayLength && (type.resource == ResourceKind::None || !type.isStdArray || !type.innerArrayLengths.empty())) {
			throw CompileError(member + " is " + (type.resource == ResourceKind::None
				? "an array of pointers, which is not lowered; a pointer member is one buffer"
				: "a C array of textures or samplers; write array<T, N>") + "");
		}

		ArgumentMember entry;
		entry.field = &field;
		entry.length = type.arrayLength.value_or(1);
		entry.isArray = type.arrayLength.has_value();
		const int64_t id = field.attributes.id ? static_cast<int64_t>(*field.attributes.id) : previousMax + 1;
		if (id <= previousMax) {
			throw CompileError(member + " has id " + std::to_string(id) + ", which does not follow the id "
				+ std::to_string(previousMax) + " before it; the ids of an argument buffer increase and none repeats");
		}
		entry.id = static_cast<uint32_t>(id);
		previousMax = id + static_cast<int64_t>(entry.length) - 1;

		if (type.resource == ResourceKind::None) {
			Parameter pointer;
			pointer.type = type;
			pointer.name = parameter.name + "." + field.name;
			declareBufferParameter(pointer, index, metalIndex, false);
			entry.blockMember = _bindings[pointer.name].memberIndex;
		}
		buffer.members.push_back(entry);
	}
	_argumentBuffers.push_back(std::move(buffer));
}

// Each texture and sampler member at the next binding, then the argument buffer's reflection entry.
void Emitter::declareArgumentBufferResources() {
	for (ArgumentBuffer& buffer: _argumentBuffers) {
		std::string members;
		// Metal's argument encoder packs the members in declaration order, 8 bytes per element (a texture,
		// a sampler or a pointer is 8 bytes aligned to 8), arrays contiguous; the ids say which slot, not where.
		uint64_t offset = 0;
		for (ArgumentMember& member: buffer.members) {
			offset = alignTo(offset, std::max<uint32_t>(8, member.field->alignment));
			const uint64_t size = uint64_t(8) * member.length;
			if (offset + size > UINT32_MAX) {
				throw CompileError("an argument buffer is larger than 4 GiB, which a buffer offset cannot hold");
			}
			const std::string layout = ", \"offset\": " + std::to_string(offset)
				+ ", \"size\": " + std::to_string(size);
			offset += size;
			const Type& type = member.field->type;
			const std::string name = buffer.parameter->name + "." + member.field->name;
			std::string json;
			if (type.resource == ResourceKind::None) {
				const bool readOnly = type.isConst || type.addressSpace == AddressSpace::Constant;
				json = "{ \"name\": \"" + member.field->name + "\", \"kind\": \"Pointer\", \"id\": "
					+ std::to_string(member.id) + ", \"array_length\": " + std::to_string(member.length) + layout
					+ ", \"descriptor\": " + descriptorJson(0) + ", \"descriptor_type\": \"Address\""
					+ ", \"member\": " + std::to_string(member.blockMember)
					+ ", \"access\": \"" + (readOnly ? "Read" : "ReadWrite") + "\" }";
			} else if (type.resource == ResourceKind::Sampler) {
				member.binding = _nextBinding++;
				declareSamplerVariable(type, name, member.binding, member.isArray ? member.length : 0);
				json = "{ \"name\": \"" + member.field->name + "\", \"kind\": \"Sampler\", \"id\": "
					+ std::to_string(member.id) + ", \"array_length\": " + std::to_string(member.length) + layout
					+ ", \"descriptor\": " + descriptorJson(member.binding) + ", \"descriptor_type\": \"Sampler\" }";
			} else {
				member.binding = _nextBinding++;
				declareTextureVariable(type, name, member.binding, member.isArray ? member.length : 0);
				const bool texelBuffer = type.resource == ResourceKind::TextureBuffer;
				json = "{ \"name\": \"" + member.field->name + "\", \"kind\": \"Texture\", \"id\": "
					+ std::to_string(member.id) + ", \"array_length\": " + std::to_string(member.length) + layout
					+ ", \"descriptor\": " + descriptorJson(member.binding) + ", \"descriptor_type\": \""
					+ (texelBuffer ? (type.isStorageTexture() ? "StorageTexelBuffer" : "UniformTexelBuffer")
						: type.isStorageTexture() ? "StorageImage" : "SampledImage") + "\""
					+ ", \"texture_access\": \""
					+ (type.textureAccess == TextureAccess::Write ? "Write"
						: type.textureAccess == TextureAccess::Read ? "Read"
						: type.textureAccess == TextureAccess::ReadWrite ? "ReadWrite" : "Sample") + "\" }";
			}
			members += (members.empty() ? "" : ", ") + json;
		}
		addReflectionEntry("{ \"kind\": \"ArgumentBuffer\", \"metal_index\": " + std::to_string(buffer.metalIndex)
			+ ", \"param_index\": " + std::to_string(buffer.index)
			+ ", \"name\": \"" + buffer.parameter->name + "\", \"address_space\": \""
			+ addressSpaceName(buffer.parameter->type.addressSpace) + "\", \"encoded_length\": "
			+ std::to_string(offset) + ", \"alignment\": 8, \"members\": [ " + members + " ] }");
	}
}

// A helper is emitted once per module, whichever entry point reaches it first, so whether its resource
// parameters may be non-uniform is a property of the module: any argument buffer struct with a descriptor array.
bool Emitter::hasResourceArrays() const {
	return std::any_of(_unit.structs.begin(), _unit.structs.end(), [](const StructDecl& decl) {
		return std::any_of(decl.fields.begin(), decl.fields.end(), [](const StructField& field) {
			return field.type.resource != ResourceKind::None && field.type.arrayLength;
		});
	});
}

namespace {

// "a.b.c" for a chain of "." members on a name, else empty.
std::string dottedName(const Expression& expression) {
	if (expression.kind == ExpressionKind::Identifier) {
		return expression.fileScope ? std::string() : expression.name;
	}
	if (expression.kind != ExpressionKind::Member || expression.isArrow || !expression.left) {
		return {};
	}
	const std::string base = dottedName(*expression.left);
	return base.empty() ? base : base + "." + expression.memberName;
}

// The struct-of-resources parameters of one function: each parameter and nested struct by dotted name.
using ResourceStructs = std::map<std::string, const StructDecl*>;
// For each helper name, the argument positions at which it takes a struct of resources, and which.
using ResourceCallees = std::map<std::string, std::set<std::pair<size_t, const StructDecl*>>>;

// Turns uses of the members of a flattened parameter into the names of the bindings they were flattened to.
struct Rewriter {
	// The argument buffers, by parameter name.
	const std::map<std::string, const StructDecl*>& buffers;
	const ResourceStructs& structs;
	// The dotted names of the members that are parameters of their own.
	const std::set<std::string>& paths;
	const ResourceCallees& callees;

	static void rename(ExpressionPtr& node, const std::string& name) {
		auto named = std::make_unique<Expression>();
		named->kind = ExpressionKind::Identifier;
		named->name = name;
		named->line = node->line;
		node = std::move(named);
	}

	[[noreturn]] void asValue(const std::string& name) const {
		throw CompileError("the argument buffer \"" + name + "\" is used as a value; mslc flattens it to "
			"one binding per member, so only its members (" + name + ".member) can be named");
	}

	void declaration(const std::optional<VariableDeclaration>& declared, ExpressionPtr VariableDeclaration::* slot) const {
		if (!declared) {
			return;
		}
		if (buffers.count(declared->name) || structs.count(declared->name)) {
			throw CompileError("\"" + declared->name + "\" is declared here and is also an argument buffer or "
				"struct-of-resources parameter; mslc resolves its members by name, so it cannot be shadowed");
		}
		auto& mutableDeclared = const_cast<VariableDeclaration&>(*declared);
		expression(mutableDeclared.*slot);
		for (ExpressionPtr& length: mutableDeclared.deferredLengths) {
			expression(length);
		}
	}

	void expression(ExpressionPtr& node) const {
		if (!node) {
			return;
		}
		if (node->kind == ExpressionKind::Member && node->left && node->left->kind == ExpressionKind::Identifier
			&& !node->left->fileScope) {
			const auto found = buffers.find(node->left->name);
			if (found != buffers.end()) {
				const std::string& base = node->left->name;
				if (node->isArrow) {
					throw CompileError("\"" + base + "\" is a reference to an argument buffer; its members are "
						"reached with \".\"");
				}
				const bool known = std::any_of(found->second->fields.begin(), found->second->fields.end(),
					[&](const StructField& field) { return field.name == node->memberName; });
				if (!known) {
					throw CompileError("the argument buffer \"" + base + "\" (" + found->second->name
						+ ") has no member \"" + node->memberName + "\"");
				}
				rename(node, base + "." + node->memberName);
				return;
			}
		}
		if (node->kind == ExpressionKind::Call && node->left && node->left->kind == ExpressionKind::Identifier) {
			expandArguments(*node);
		}
		if (node->kind == ExpressionKind::Member) {
			const std::string path = dottedName(*node);
			if (paths.count(path)) {
				rename(node, path);
				return;
			}
		}
		if (node->kind == ExpressionKind::Identifier && !node->fileScope && structs.count(node->name)) {
			throw CompileError("the struct of resources \"" + node->name + "\" is used as a whole; mslc passes it, or a "
				"struct in it, only to a function (not a template or member function) that takes it by value, and "
				"otherwise takes its members (" + node->name + ".member), so it is not copied or bound to a reference");
		}
		if (node->kind == ExpressionKind::Identifier && !node->fileScope && buffers.count(node->name)) {
			asValue(node->name);
		}
		expression(node->left);
		expression(node->right);
		for (ExpressionPtr& argument: node->arguments) {
			expression(argument);
		}
		for (InitializerElement& element: node->elements) {
			expression(element.value);
		}
	}

	// The members of the struct "path" names, one argument each, in the order the parameters were made.
	void members(const std::string& path, const StructDecl& decl, size_t line, std::vector<ExpressionPtr>& out) const {
		for (const StructField& field: decl.fields) {
			const std::string name = path + "." + field.name;
			const auto nested = structs.find(name);
			if (nested != structs.end()) {
				members(name, *nested->second, line, out);
				continue;
			}
			auto named = std::make_unique<Expression>();
			named->kind = ExpressionKind::Identifier;
			named->name = name;
			named->line = line;
			out.push_back(std::move(named));
		}
	}

	// An argument that names a struct the function called takes there becomes its members.
	void expandArguments(Expression& call) const {
		std::vector<std::string> names = call.left->overloadNames;
		if (names.empty()) {
			names.push_back(call.left->name);
		}
		std::vector<ExpressionPtr> expanded;
		for (size_t i = 0; i < call.arguments.size(); ++i) {
			const auto found = structs.find(dottedName(*call.arguments[i]));
			const bool taken = found != structs.end() && std::any_of(names.begin(), names.end(),
				[&](const std::string& name) {
					const auto callee = callees.find(name);
					return callee != callees.end() && callee->second.count({ i, found->second });
				});
			if (taken) {
				members(found->first, *found->second, call.arguments[i]->line, expanded);
			} else {
				expanded.push_back(std::move(call.arguments[i]));
			}
		}
		call.arguments = std::move(expanded);
	}

	void statement(Statement& node) const {
		expression(node.expression);
		expression(node.assertCondition);
		expression(node.forCondition);
		expression(node.forIncrement);
		expression(node.whileCondition);
		declaration(node.declaration, &VariableDeclaration::initializer);
		declaration(node.forInitializer, &VariableDeclaration::initializer);
		for (StatementPtr& child: node.children) {
			statement(*child);
		}
		for (StatementPtr* nested: { &node.thenBranch, &node.elseBranch, &node.forBody, &node.whileBody }) {
			if (*nested) {
				statement(**nested);
			}
		}
		for (SwitchCase& kase: node.switchCases) {
			expression(kase.value);
			for (StatementPtr& child: kase.body) {
				statement(*child);
			}
		}
		for (StatementPtr& child: node.switchPreamble) {
			statement(*child);
		}
	}
};

}

// Names every use of "buffer.member" as the flattened binding "buffer.member", so the body reaches a texture,
// a sampler or a pointer member as it would a parameter of that name. The body belongs to this entry point
// alone (an argument buffer is not passed to a helper), and the rewrite is the same each time the entry point
// is emitted. A use of the buffer that is not a member access is refused.
void Emitter::rewriteArgumentBufferUses() {
	if (_argumentBuffers.empty()) {
		return;
	}
	std::map<std::string, const StructDecl*> buffers;
	for (const ArgumentBuffer& buffer: _argumentBuffers) {
		buffers[buffer.parameter->name] = argumentBufferStructOf(buffer.parameter->type);
	}
	Statement& body = const_cast<Statement&>(*_entryPoint->body);
	const ResourceStructs noStructs;
	const std::set<std::string> noPaths;
	const ResourceCallees noCallees;
	Rewriter{ buffers, noStructs, noPaths, noCallees }.statement(body);
}

namespace {

bool isResourceValue(const Type& type) {
	return (type.isTexture() || type.resource == ResourceKind::Sampler) && !type.isPointer && !type.arrayLength;
}

bool isBufferPointer(const Type& type) {
	return type.resource == ResourceKind::None && type.isPointer && !type.arrayLength
		&& (type.addressSpace == AddressSpace::Device || type.addressSpace == AddressSpace::Constant);
}

const StructDecl* nestedStruct(const TranslationUnit& unit, const Type& type) {
	return type.namedType.empty() || type.isPointer || type.arrayLength ? nullptr : unit.findStruct(type.namedType);
}

bool holdsResources(const TranslationUnit& unit, const StructDecl& decl, unsigned depth = 0) {
	return depth <= 16 && std::any_of(decl.fields.begin(), decl.fields.end(), [&](const StructField& field) {
		const StructDecl* nested = nestedStruct(unit, field.type);
		return field.type.resource != ResourceKind::None || isBufferPointer(field.type)
			|| (nested && holdsResources(unit, *nested, depth + 1));
	});
}

// Whether every member of "decl" can be a parameter of its own.
bool isResourceStruct(const TranslationUnit& unit, const StructDecl& decl, unsigned depth = 0) {
	return depth <= 16 && !decl.fields.empty()
		&& std::all_of(decl.fields.begin(), decl.fields.end(), [&](const StructField& field) {
			const StructDecl* nested = nestedStruct(unit, field.type);
			return field.unionId == 0 && !field.attributes.id && (isResourceValue(field.type)
				|| isBufferPointer(field.type) || (nested && isResourceStruct(unit, *nested, depth + 1)));
		});
}

// A struct of thread pointers to textures and samplers, which resource_structs.cpp lowers.
bool holdsResourcePointers(const TranslationUnit& unit, const StructDecl& decl, unsigned depth = 0) {
	return depth <= 16 && std::any_of(decl.fields.begin(), decl.fields.end(), [&](const StructField& field) {
		const StructDecl* nested = nestedStruct(unit, field.type);
		return (field.type.resource != ResourceKind::None && field.type.isPointer)
			|| (nested && holdsResourcePointers(unit, *nested, depth + 1));
	});
}

// The struct of resources a parameter takes by value, or null. An entry point's is one that holds any resource, so
// that a member that is none is reported; a helper's is one of nothing else, since other structs are values.
const StructDecl* resourceParameterStruct(const TranslationUnit& unit, const Parameter& parameter, bool entry) {
	const Type& type = parameter.type;
	const StructDecl* decl = nestedStruct(unit, type);
	if (!decl || parameter.isReference || parameter.arraySuffix || parameter.hasDefault || parameter.attributes.stageIn
		|| (type.addressSpace != AddressSpace::None && type.addressSpace != AddressSpace::Thread)
		|| std::any_of(decl->fields.begin(), decl->fields.end(),
			[](const StructField& field) { return field.attributes.id.has_value(); })
		|| holdsResourcePointers(unit, *decl)) {
		return nullptr;
	}
	return (entry ? holdsResources(unit, *decl) : isResourceStruct(unit, *decl)) ? decl : nullptr;
}

// One parameter per leaf member of "decl", in declaration order, named by its dotted path (MSL 2.12.2).
void flattenResources(const TranslationUnit& unit, const FunctionDecl& function, const std::string& path,
	const StructDecl& decl, std::vector<Parameter>& out, ResourceStructs& structs, std::set<std::string>& paths,
	unsigned depth) {
	if (depth > 16) {
		throw CompileError("\"" + path + "\" nests structs of resources more than 16 deep");
	}
	structs[path] = &decl;
	for (const StructField& field: decl.fields) {
		const std::string name = path + "." + field.name;
		if (field.unionId == 0 && (isResourceValue(field.type) || isBufferPointer(field.type))) {
			Parameter leaf;
			leaf.type = field.type;
			leaf.name = name;
			leaf.attributes.bufferIndex = field.attributes.bufferIndex;
			leaf.attributes.textureIndex = field.attributes.textureIndex;
			leaf.attributes.samplerIndex = field.attributes.samplerIndex;
			out.push_back(std::move(leaf));
			paths.insert(name);
		} else if (const StructDecl* nested = nestedStruct(unit, field.type); nested && field.unionId == 0) {
			flattenResources(unit, function, name, *nested, out, structs, paths, depth + 1);
		} else {
			throw CompileError("the member \"" + name + "\" of a struct passed to \"" + function.name + "\" is not a "
				"buffer, a texture or a sampler; a struct of resources holds only those and structs of them, and "
				"mslc does not lower an array of them there");
		}
	}
}

void expandFunction(const TranslationUnit& unit, FunctionDecl& function, const ResourceCallees& callees) {
	const bool entry = !function.isHelper();
	// A member function's calls name its object first, which the positions below do not count.
	if (!function.parameters.empty() && function.parameters[0].name == "this") {
		return;
	}
	std::vector<Parameter> expanded;
	ResourceStructs structs;
	std::set<std::string> paths;
	for (const Parameter& parameter: function.parameters) {
		const StructDecl* decl = resourceParameterStruct(unit, parameter, entry);
		if (!decl) {
			expanded.push_back(parameter);
			continue;
		}
		const ParameterAttributes& attributes = parameter.attributes;
		if (entry && (attributes.bufferIndex || attributes.textureIndex || attributes.samplerIndex
			|| attributes.threadgroupIndex || attributes.builtin || attributes.colorIndex
			|| !attributes.functionConstant.empty())) {
			throw CompileError("parameter \"" + parameter.name + "\" is a struct of resources taken by value, "
				"which takes no attribute of its own; its members carry them");
		}
		flattenResources(unit, function, parameter.name, *decl, expanded, structs, paths, 0);
	}
	if (structs.empty()) {
		return;
	}
	function.parameters = std::move(expanded);
	if (entry) {
		checkUniqueResourceSlots(function);
	}
	if (function.body) {
		const std::map<std::string, const StructDecl*> noBuffers;
		Rewriter{ noBuffers, structs, paths, callees }.statement(*function.body);
	}
}

}

// Replaces each parameter that is a struct of resources taken by value by its members, so that numbering,
// reflection and SPIR-V are those of separate parameters. A struct with [[id]] is an argument buffer.
void expandResourceParameters(TranslationUnit& unit) {
	ResourceCallees callees;
	for (const FunctionDecl& helper: unit.helpers) {
		const bool member = !helper.parameters.empty() && helper.parameters[0].name == "this";
		for (size_t i = 0; !member && i < helper.parameters.size(); ++i) {
			if (const StructDecl* decl = resourceParameterStruct(unit, helper.parameters[i], false)) {
				callees[helper.name].insert({ i, decl });
			}
		}
	}
	for (FunctionDecl& function: unit.functions) {
		expandFunction(unit, function, callees);
	}
	for (FunctionDecl& helper: unit.helpers) {
		expandFunction(unit, helper, callees);
	}
}

}
