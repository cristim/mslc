// The pixel data types of MSL 2.7: a load is the ALU value of the stored bits and a store the reverse, by
// the conversion rules of chapter 8, which the <metal_pack> functions follow too.
#include "sema/emitter.h"

namespace mslc {

const StructDecl* Emitter::pixelOf(Id type) {
	TypeTable::StructForm form;
	const StructDecl* decl = _types.structForm(type, form) ? _unit.findStruct(form.name) : nullptr;
	return decl && decl->pixel ? decl : nullptr;
}

Id Emitter::pixelAluType(const StructDecl& decl) {
	return _types.vector(decl.pixelScalar, decl.pixel->channels);
}

Id Emitter::pixelLoad(Id pixel, const StructDecl& decl) {
	const PixelFormat& format = *decl.pixel;
	const uint32_t n = format.channels;
	TypeTable::StructForm form;
	_types.structForm(_builder.typeOf(pixel), form);
	Id stored = _builder.emitTyped(spirv::OpCompositeExtract, form.declared[0], { pixel, 0 });
	// A packed vector in the laid-out form is an array of its components.
	if (form.declared[0] != form.value[0]) {
		std::vector<uint32_t> lanes;
		for (uint32_t i = 0; i < n; ++i) {
			lanes.push_back(_builder.emitTyped(spirv::OpCompositeExtract, _types.componentOf(form.value[0]), { stored, i }));
		}
		stored = _builder.emitTyped(spirv::OpCompositeConstruct, form.value[0], lanes);
	}

	const Id floatVector = _types.vector(ScalarKind::Float, n);
	Id floats = InvalidId;
	switch (format.encoding) {
		case PixelEncoding::Unorm:
		case PixelEncoding::Snorm:
		case PixelEncoding::Srgb: {
			const PackEncoding encoding = format.encoding == PixelEncoding::Unorm ? PackEncoding::Unorm
				: format.encoding == PixelEncoding::Snorm ? PackEncoding::Snorm : PackEncoding::Srgb;
			floats = unpackNormalized(convert(stored, form.value[0], _types.vector(ScalarKind::UInt, n)),
				encoding, format.bits, n);
			break;
		}
		case PixelEncoding::Rgb10a2:
			floats = unpackFields(*findFieldPackBuiltin("unpack_unorm10a2_to_float"), stored);
			break;
		case PixelEncoding::Rg11b10f:
		case PixelEncoding::Rgb9e5:
			throw CompileError("reading the value of " + decl.name + " is not lowered yet; copying it is");
	}
	return convert(floats, floatVector, pixelAluType(decl));
}

Id Emitter::pixelStore(Id value, const StructDecl& decl, Id pixelType) {
	const PixelFormat& format = *decl.pixel;
	const uint32_t n = format.channels;
	TypeTable::StructForm form;
	_types.structForm(pixelType, form);
	const Id floats = convert(value, _builder.typeOf(value), _types.vector(ScalarKind::Float, n));

	Id stored = InvalidId;
	switch (format.encoding) {
		case PixelEncoding::Unorm:
		case PixelEncoding::Snorm:
		case PixelEncoding::Srgb: {
			const PackEncoding encoding = format.encoding == PixelEncoding::Unorm ? PackEncoding::Unorm
				: format.encoding == PixelEncoding::Snorm ? PackEncoding::Snorm : PackEncoding::Srgb;
			stored = convert(packNormalized(floats, encoding, format.bits, n),
				_types.vector(ScalarKind::UInt, n), form.value[0]);
			break;
		}
		case PixelEncoding::Rgb10a2:
			stored = packFields(*findFieldPackBuiltin("pack_float_to_unorm10a2"), floats);
			break;
		case PixelEncoding::Rg11b10f:
		case PixelEncoding::Rgb9e5:
			throw CompileError("storing a value into " + decl.name + " is not lowered yet; copying one is");
	}

	if (form.declared[0] != form.value[0]) {
		std::vector<uint32_t> lanes;
		for (uint32_t i = 0; i < n; ++i) {
			lanes.push_back(_builder.emitTyped(spirv::OpCompositeExtract, _types.componentOf(form.value[0]), { stored, i }));
		}
		stored = _builder.emitTyped(spirv::OpCompositeConstruct, form.declared[0], lanes);
	}
	return composeStruct(pixelType, { stored });
}

Id Emitter::convertAssigned(Id value, Id toType) {
	const Id fromType = _builder.typeOf(value);
	const StructDecl* from = pixelOf(fromType);
	const StructDecl* to = pixelOf(toType);
	if (to && !from) {
		if (fromType != pixelAluType(*to)) {
			throw CompileError(to->name + " is assigned from a value of its ALU type or from another " + to->name);
		}
		return pixelStore(value, *to, toType);
	}
	TypeTable::StructForm form;
	if (from && !_types.structForm(toType, form)) {
		if (toType != pixelAluType(*from)) {
			throw CompileError(from->name + " is assigned to its ALU type or to another " + from->name);
		}
		return pixelLoad(value, *from);
	}
	return convertImplicit(value, toType);
}

} // namespace mslc
