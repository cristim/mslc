// EXPECT: valid
// DISASM: OpCapability ImageCubeArray
// DISASM: OpTypeImage %uint Cube 0 1 0 2 R32ui
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %uint %[0-9]+ 2[^0-9]
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %uint %[0-9]+ 0[^0-9]
// DISASM-CAPTURE: (%[0-9]+) = OpIMul %uint %[0-9]+ %uint_6
// DISASM-MATCH-CAPTURED: OpIMul %uint $2 %uint_6
// DISASM-MATCH-CAPTURED: (%[0-9]+) = OpIAdd %uint $3 $1[^0-9]
// DISASM-MATCH: OpCompositeConstruct %v3uint %[0-9]+ %[0-9]+[^ 0-9]
// DISASM: OpImageTexelPointer %_ptr_Image_uint
// DISASM: OpAtomicIAdd %uint
// DISASM: OpAtomicExchange %uint
// REFLECT: "storage_format": "R32ui"
//
// MSL 4.1 6.13.7 lines 12678 to 12735: cube array atomics take (coord, face, array); the layer is
// face + 6 * array, the array index being the one multiplied.
#include <metal_stdlib>
using namespace metal;
kernel void k(texturecube_array<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]],
	uint3 id [[thread_position_in_grid]])
{
	uint4 a = t.atomic_fetch_add(id.xy, id.z, id.x, uint4(1u));
	o[id.x] = a.x + t.atomic_exchange(id.xy, id.z, id.y, a).x;
}
