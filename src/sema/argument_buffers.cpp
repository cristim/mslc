#include "sema/emitter.h"

#include "layout.h"

namespace mslc {

// An argument buffer is a struct with a texture or sampler member or one carrying [[id]] (the MSL
// specification, 2.13). A struct of thread pointers to textures and samplers is not one: it is a set of
// names (resource_structs.cpp).
bool isArgumentBufferStruct(const StructDecl& decl) {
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
	}
}

namespace {

// The ids a member takes (MSL 2.13): one, or those of its array elements and struct members one after another.
uint64_t idsTaken(const Type& type, const TranslationUnit& unit) {
	uint64_t count = 1;
	const StructDecl* nested = type.isPointer || type.namedType.empty() ? nullptr : unit.findStruct(type.namedType);
	if (nested) {
		count = 0;
		for (const StructField& field: nested->fields) {
			if (field.attributes.id) {
				throw CompileError("\"" + nested->name + "\" has [[id]] members and is nested in an argument buffer, "
					"which is not lowered");
			}
			count += idsTaken(field.type, unit);
		}
		// An empty struct keeps an id, so that no two members share one.
		count = std::max<uint64_t>(1, count);
	}
	if (type.arrayLength) {
		count *= *type.arrayLength;
		for (const uint32_t inner: type.innerArrayLengths) {
			count *= inner;
		}
	}
	return count;
}

}

const StructDecl* Emitter::argumentBufferStructOf(const Type& type) const {
	if (type.namedType.empty()) {
		return nullptr;
	}
	const StructDecl* decl = _unit.findStruct(type.namedType);
	return decl && isArgumentBufferStruct(*decl) ? decl : nullptr;
}

// A parameter that is an argument buffer. Textures and samplers are bindings of their own, declared with the
// other resources (declareArgumentBufferResources). The other members are read from the buffer's memory, so a
// buffer that has any is also an ordinary buffer parameter at the same index.
void Emitter::declareArgumentBuffer(const Parameter& parameter, size_t index, uint32_t metalIndex) {
	const StructDecl& decl = *argumentBufferStructOf(parameter.type);
	const std::string what = "argument buffer \"" + parameter.name + "\" (" + decl.name + ")";
	if (!parameter.isReference && !parameter.type.isPointer) {
		throw CompileError(what + " is taken by value; an argument buffer is taken by reference or pointer in the "
			"constant or device address space");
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
	const StorageLayout layout = _types.storageLayoutFor(decl);
	if (layout.size > UINT32_MAX) {
		throw CompileError("an argument buffer is larger than 4 GiB, which a buffer offset cannot hold");
	}
	buffer.encodedLength = layout.size;
	buffer.alignment = layout.alignment;

	int64_t previousMax = -1;
	for (size_t i = 0; i < decl.fields.size(); ++i) {
		const StructField& field = decl.fields[i];
		const Type& type = field.type;
		const std::string member = "the member \"" + field.name + "\" of " + what;
		if (field.unionId != 0) {
			throw CompileError(member + " is in a union, which an argument buffer cannot contain");
		}
		if (!field.attributes.functionConstant.empty()) {
			throw CompileError(member + " has [[function_constant]], which is not lowered in an argument buffer");
		}
		if (type.resource != ResourceKind::None) {
			if (type.isPointer) {
				throw CompileError(member + " is a pointer to a " + typeName(type) + ", which an argument buffer "
					"does not hold; declare the texture or sampler itself");
			}
			if (!type.isTexture() && type.resource != ResourceKind::Sampler) {
				throw CompileError(member + " is a " + typeName(type) + ", which mslc does not lower in an "
					"argument buffer; it takes textures, samplers, pointers and data");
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
		}
		if (type.arrayLength && (type.isPointer
				|| (type.resource != ResourceKind::None && (!type.isStdArray || !type.innerArrayLengths.empty())))) {
			throw CompileError(member + " is " + (type.isPointer
				? "an array of pointers, which is not lowered; a pointer member is one buffer"
				: "a C array of textures or samplers; write array<T, N>") + "");
		}

		ArgumentMember entry;
		entry.field = &field;
		entry.length = type.arrayLength.value_or(1);
		for (const uint32_t inner: type.innerArrayLengths) {
			entry.length *= inner;
		}
		entry.isArray = type.arrayLength.has_value();
		const int64_t id = field.attributes.id ? static_cast<int64_t>(*field.attributes.id) : previousMax + 1;
		if (id <= previousMax) {
			throw CompileError(member + " has id " + std::to_string(id) + ", which does not follow the id "
				+ std::to_string(previousMax) + " before it; the ids of an argument buffer increase and none repeats");
		}
		entry.id = static_cast<uint32_t>(id);
		previousMax = id + static_cast<int64_t>(idsTaken(type, _unit)) - 1;
		entry.offset = layout.offsets[i];
		entry.size = memberLayout(type, &_unit).size;
		buffer.readsMemory = buffer.readsMemory || type.resource == ResourceKind::None;
		buffer.members.push_back(entry);
	}
	if (buffer.readsMemory) {
		declareBufferParameter(parameter, index, metalIndex);
	}
	_argumentBuffers.push_back(std::move(buffer));
}

// Each texture and sampler member at the next binding, then the argument buffer's reflection entry.
void Emitter::declareArgumentBufferResources() {
	for (ArgumentBuffer& buffer: _argumentBuffers) {
		std::string members;
		for (ArgumentMember& member: buffer.members) {
			const std::string layout = ", \"offset\": " + std::to_string(member.offset)
				+ ", \"size\": " + std::to_string(member.size);
			const Type& type = member.field->type;
			const std::string name = buffer.parameter->name + "." + member.field->name;
			std::string json;
			if (type.resource == ResourceKind::None && !type.isPointer) {
				Type element = type;
				element.arrayLength.reset();
				element.innerArrayLengths.clear();
				element.isConst = false;
				json = "{ \"name\": \"" + member.field->name + "\", \"kind\": \"Data\", \"id\": "
					+ std::to_string(member.id) + ", \"array_length\": " + std::to_string(member.length) + layout
					+ ", \"type\": \"" + typeName(element) + "\""
					+ (member.isArray ? ", \"array_stride\": " + std::to_string(arrayStrides(type, &_unit).back())
						: std::string())
					+ " }";
			} else if (type.isPointer) {
				const bool readOnly = type.isConst || type.addressSpace == AddressSpace::Constant;
				json = "{ \"name\": \"" + member.field->name + "\", \"kind\": \"Pointer\", \"id\": "
					+ std::to_string(member.id) + ", \"array_length\": " + std::to_string(member.length) + layout
					+ ", \"descriptor\": " + descriptorJson(0) + ", \"descriptor_type\": \"Address\""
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
			+ std::to_string(buffer.encodedLength) + ", \"alignment\": " + std::to_string(buffer.alignment)
			// What a host has to support beyond binding the members' descriptors; it refuses one it does not know.
			+ (buffer.readsMemory ? ", \"requires\": [ \"buffer_memory\" ]" : "")
			+ ", \"members\": [ " + members + " ] }");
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

struct Named {
	const StructDecl* decl;
	bool isPointer;
};

struct Rewriter {
	const std::map<std::string, Named>& buffers;

	[[noreturn]] void asValue(const std::string& name) const {
		if (buffers.at(name).isPointer) {
			throw CompileError("the argument buffer \"" + name + "\" is passed as a pointer and used as a value or "
				"indexed past element 0, which would index an array of argument buffers or copy one; only its "
				"members (" + name + "->member) can be named");
		}
		throw CompileError("the argument buffer \"" + name + "\" is used as a value; its textures and samplers are "
			"bound one by one, so only its members (" + name + ".member) can be named");
	}

	// The buffer whose member is named by r.m, or for a pointer by p->m, (*p).m or p[0].m.
	const std::pair<const std::string, Named>* bufferOf(const Expression& base, bool isArrow) const {
		const bool element = !isArrow && base.kind == ExpressionKind::Index && base.left && base.arguments.size() == 1
			&& literalIndex(*base.arguments[0]) == 0;
		const Expression& name = element ? *base.left : base;
		if (name.kind != ExpressionKind::Identifier || name.fileScope) {
			return nullptr;
		}
		const auto found = buffers.find(name.name);
		if (found == buffers.end() || (element && !found->second.isPointer)) {
			return nullptr;
		}
		if (!element && isArrow != found->second.isPointer) {
			throw CompileError("\"" + name.name + "\" is a " + (found->second.isPointer ? "pointer" : "reference")
				+ " to an argument buffer; its members are reached with \"" + (found->second.isPointer ? "->" : ".")
				+ "\"");
		}
		return &*found;
	}

	void declaration(const std::optional<VariableDeclaration>& declared, ExpressionPtr VariableDeclaration::* slot) const {
		if (!declared) {
			return;
		}
		if (buffers.count(declared->name)) {
			throw CompileError("\"" + declared->name + "\" is declared here and is also an argument buffer "
				"parameter; mslc resolves its members by name, so it cannot be shadowed");
		}
		auto& mutableDeclared = const_cast<VariableDeclaration&>(*declared);
		expression(mutableDeclared.*slot);
	}

	void expression(ExpressionPtr& node) const {
		if (!node) {
			return;
		}
		if (node->kind == ExpressionKind::Member && node->left) {
			if (const auto* found = bufferOf(*node->left, node->isArrow)) {
				const std::string& base = found->first;
				const std::vector<StructField>& fields = found->second.decl->fields;
				const auto field = std::find_if(fields.begin(), fields.end(),
					[&](const StructField& candidate) { return candidate.name == node->memberName; });
				if (field == fields.end()) {
					throw CompileError("the argument buffer \"" + base + "\" (" + found->second.decl->name
						+ ") has no member \"" + node->memberName + "\"");
				}
				// Any other member is an ordinary access to the buffer's memory.
				if (field->type.resource == ResourceKind::None) {
					return;
				}
				auto named = std::make_unique<Expression>();
				named->kind = ExpressionKind::Identifier;
				named->name = base + "." + node->memberName;
				named->line = node->line;
				node = std::move(named);
				return;
			}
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

	void statement(Statement& node) const {
		expression(node.expression);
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

// Names every use of a texture or sampler member as the binding "buffer.member", so the body reaches it as it
// would a parameter of that name; other members are left to the ordinary buffer access. The body belongs to
// this entry point alone (an argument buffer is not passed to a helper), and the rewrite is the same each time
// the entry point is emitted. A use of the buffer that is not a member access is refused.
void Emitter::rewriteArgumentBufferUses() {
	if (_argumentBuffers.empty()) {
		return;
	}
	std::map<std::string, Named> buffers;
	for (const ArgumentBuffer& buffer: _argumentBuffers) {
		buffers[buffer.parameter->name] = { argumentBufferStructOf(buffer.parameter->type),
			buffer.parameter->type.isPointer };
	}
	Statement& body = const_cast<Statement&>(*_entryPoint->body);
	Rewriter{ buffers }.statement(body);
}

}
