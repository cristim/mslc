// Copyright (C) 2026 Lubos Dolezel
#include "sema/emitter.h"

namespace mslc {

// Two facts about a texture binding are not known when a library is compiled and can change from one draw to
// the next: whether a texture is bound at all (setFragmentTexture: with nil), and whether the texture bound
// for writing has an sRGB pixel format, which Metal encodes on write while Vulkan has no sRGB storage image.
// Both travel as data, in a push constant block that the host writes before each draw or dispatch: one bit
// per Metal texture index (0 to 127) in each of two 128-bit vectors, "null" first and "srgb write" second.
// An entry point has the block only when it asks for the bits, so a library that does neither is unchanged.
// The reflection's "texture_flags" says where the block lives in the push constant range for the stage.

namespace {

constexpr uint32_t kFlagWords = 8;          // 4 words of null bits, 4 words of sRGB write bits
constexpr uint32_t kFlagBytes = kFlagWords * 4;
constexpr uint32_t kSrgbWordBase = 4;

bool isNullTextureName(const std::string& name) {
	return name == "is_null_texture";
}

// A float or half colour texture that the function can write to: the textures whose writes may have to
// encode.
bool writesColour(const Type& type) {
	const bool writable = type.textureAccess == TextureAccess::Write || type.textureAccess == TextureAccess::ReadWrite;
	return writable && type.isTexture() && !type.isDepth && type.resource != ResourceKind::TextureBuffer
		&& textureSampledKind(type.scalar) == ScalarKind::Float;
}

} // namespace

// Declares the block when this entry point, or a function that may be reached from it, tests a texture for
// null or writes a colour texture through a parameter. It has to be in the interface before OpEntryPoint is
// emitted, so this runs with the other resource declarations.
void Emitter::declareTextureFlags(const std::vector<std::pair<size_t, const Parameter*>>& resources) {
	bool needed = false;
	for (const auto& [index, parameter]: resources) {
		(void)index;
		if (writesColour(parameter->type)) {
			needed = true;
		}
	}
	if (!needed && _entryPoint->body && callsFunction(*_entryPoint->body, isNullTextureName)) {
		needed = true;
	}
	for (const FunctionDecl& helper: _unit.helpers) {
		if (!needed && helper.body && callsFunction(*helper.body, isNullTextureName)) {
			needed = true;
		}
	}
	if (!needed) {
		return;
	}

	// Each stage has its own range: vertex and compute start at 0, fragment follows the vertex range.
	const uint32_t base = _entryPoint->stage == Stage::Fragment ? kFlagBytes : 0;
	std::vector<uint32_t> members(kFlagWords, _uintType);
	const Id block = _builder.emitDecl(spirv::OpTypeStruct, members);
	_builder.emit(spirv::OpDecorate, { block, static_cast<uint32_t>(spirv::Decoration::Block) });
	for (uint32_t word = 0; word < kFlagWords; ++word) {
		_builder.emit(spirv::OpMemberDecorate, { block, word,
			static_cast<uint32_t>(spirv::Decoration::Offset), base + 4 * word });
	}
	const Id pointer = _builder.emitDecl(spirv::OpTypePointer,
		{ static_cast<uint32_t>(spirv::StorageClass::PushConstant), block });
	const Id variable = _builder.emitDeclTyped(spirv::OpVariable, pointer,
		{ static_cast<uint32_t>(spirv::StorageClass::PushConstant) });
	_textureFlags.variable = variable;
	_textureFlags.offset = base;
	_interface.push_back(variable);
}

std::string Emitter::textureFlagsJson() const {
	if (_textureFlags.variable == InvalidId) {
		return std::string();
	}
	return "\t\t\t\"texture_flags\": { \"push_constant_offset\": " + std::to_string(_textureFlags.offset)
		+ ", \"push_constant_size\": " + std::to_string(kFlagBytes)
		+ ", \"null_mask_offset\": " + std::to_string(_textureFlags.offset)
		+ ", \"srgb_write_mask_offset\": " + std::to_string(_textureFlags.offset + 4 * kSrgbWordBase) + " },\n";
}

// The bit for a texture's Metal index in one of the two vectors, as a bool.
Id Emitter::textureFlagBit(const Binding& texture, bool srgbVector) {
	const uint32_t base = srgbVector ? kSrgbWordBase : 0;
	const auto load = [&](uint32_t word) {
		const Id pointer = _builder.emitTyped(spirv::OpAccessChain,
			_types.pointer(spirv::StorageClass::PushConstant, _uintType), { _textureFlags.variable, constantU32(word) });
		return _builder.emitTyped(spirv::OpLoad, _uintType, { pointer });
	};
	Id loaded = InvalidId;
	Id bit = InvalidId;
	const uint32_t metalIndex = std::get<uint32_t>(*texture.metalIndex);
	if (texture.metalIndexOffset == InvalidId) {
		loaded = load(base + metalIndex / 32);
		bit = constantU32(1u << (metalIndex % 32));
	} else {
		// The block's words are struct members, which only a constant selects, so the four are gathered first.
		const Id index = _builder.emitTyped(spirv::OpIAdd, _uintType,
			{ texture.metalIndexOffset, constantU32(metalIndex) });
		const Id words = _builder.emitTyped(spirv::OpCompositeConstruct, _types.vector(ScalarKind::UInt, 4),
			{ load(base), load(base + 1), load(base + 2), load(base + 3) });
		loaded = _builder.emitTyped(spirv::OpVectorExtractDynamic, _uintType,
			{ words, _builder.emitTyped(spirv::OpShiftRightLogical, _uintType, { index, constantU32(5) }) });
		bit = _builder.emitTyped(spirv::OpShiftLeftLogical, _uintType,
			{ constantU32(1), _builder.emitTyped(spirv::OpBitwiseAnd, _uintType, { index, constantU32(31) }) });
	}
	const Id masked = _builder.emitTyped(spirv::OpBitwiseAnd, _uintType, { loaded, bit });
	return _builder.emitTyped(spirv::OpINotEqual, _boolType, { masked, constantU32(0) });
}

// is_null_texture(t): true when no texture is bound at the entry point's texture argument. The texture is
// named by an entry point parameter. A helper function's parameter does not know the index it was passed, so
// a test inside a helper is refused.
Id Emitter::emitIsNullTexture(const Expression& call) {
	if (call.arguments.size() != 1) {
		throw CompileError("is_null_texture takes one texture argument, and this call passes "
			+ std::to_string(call.arguments.size()));
	}
	const std::optional<ResolvedResource> resolved = resourceOf(*call.arguments[0]);
	if (!resolved || !resolved->binding.pointeeMsl.isTexture()) {
		throw CompileError("the argument of is_null_texture is not a texture parameter");
	}
	if (!resolved->binding.metalIndex || _textureFlags.variable == InvalidId) {
		throw CompileError("is_null_texture is lowered on a texture parameter of the entry point itself, not on one "
			"handed to a helper function or reached through an argument buffer");
	}
	const auto* metalIndex = std::get_if<uint32_t>(&*resolved->binding.metalIndex);
	if (!metalIndex) {
		throw CompileError("is_null_texture is not lowered on a texture whose [[texture]] index is a function "
			"constant: its flag bit is found by the Metal index");
	}
	return textureFlagBit(resolved->binding, false);
}

// The value a write stores into a float or half colour texture: unchanged when the texture is not sRGB, and
// with the red, green and blue channels encoded from linear when the host says the bound texture is sRGB.
Id Emitter::encodeSrgbWrite(Id texel, const Binding& texture) {
	if (!texture.metalIndex || _textureFlags.variable == InvalidId) {
		return texel;
	}
	const auto* metalIndex = std::get_if<uint32_t>(&*texture.metalIndex);
	if (!metalIndex) {
		throw CompileError("a write to a float or half colour texture whose [[texture]] index is a function "
			"constant is not lowered: the flag that says it is sRGB is found by the Metal index");
	}
	constexpr uint32_t kPow = 26;
	constexpr uint32_t kNClamp = 81;
	const Id vector4 = _builder.typeOf(texel);
	const Id bool4 = _types.vector(ScalarKind::Bool, 4);
	const Id zero = packFloatConstant(vector4, 0.0f);
	const Id clamped = glslInstruction(kNClamp, vector4, { texel, zero, packFloatConstant(vector4, 1.0f) });
	const Id low = _builder.emitTyped(spirv::OpFMul, vector4, { clamped, packFloatConstant(vector4, 12.92f) });
	const Id curve = glslInstruction(kPow, vector4, { clamped, packFloatConstant(vector4, 1.0f / 2.4f) });
	const Id high = _builder.emitTyped(spirv::OpFSub, vector4,
		{ _builder.emitTyped(spirv::OpFMul, vector4, { curve, packFloatConstant(vector4, 1.055f) }),
			packFloatConstant(vector4, 0.055f) });
	const Id isLow = _builder.emitTyped(spirv::OpFOrdLessThan, bool4, { clamped, packFloatConstant(vector4, 0.0031308f) });
	const Id encoded = _builder.emitTyped(spirv::OpSelect, vector4, { isLow, low, high });
	const Id floatType = _types.scalar(ScalarKind::Float);
	const Id alpha = _builder.emitTyped(spirv::OpCompositeExtract, floatType, { texel, 3 });
	const Id combined = _builder.emitTyped(spirv::OpCompositeConstruct, vector4,
		{ _builder.emitTyped(spirv::OpCompositeExtract, floatType, { encoded, 0 }),
			_builder.emitTyped(spirv::OpCompositeExtract, floatType, { encoded, 1 }),
			_builder.emitTyped(spirv::OpCompositeExtract, floatType, { encoded, 2 }), alpha });
	return _builder.emitTyped(spirv::OpSelect, vector4, { textureFlagBit(texture, true), combined, texel });
}

} // namespace mslc
