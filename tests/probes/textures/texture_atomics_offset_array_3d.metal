// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 1 0 2 R32ui
// DISASM: OpTypeImage %uint 3D 0 0 0 2 R32ui
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeConstruct %v3uint %[0-9]+ %uint_0[_0-9]*
// DISASM-MATCH-CAPTURED: OpIAdd %v3uint %[0-9]+ $1[^0-9]
//
// MSL 4.1 6.13 lines 12120 to 12193 and 12320 to 12387: (coord, array, offset) on a 2D array, where the offset
// leaves the array index alone, and (coord, offset) on a 3D texture.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d_array<uint, access::read_write> a [[texture(0)]],
	texture3d<uint, access::read_write> v [[texture(1)]], uint3 id [[thread_position_in_grid]])
{
	a.atomic_fetch_add(int2(id.xy), id.z, int2(1, -1), 1u);
	v.atomic_fetch_add(int3(id), int3(-1, 0, 1), 1u);
}
