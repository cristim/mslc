// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpImageTexelPointer %_ptr_Image_uint
// DISASM: OpFunctionParameter %_ptr_UniformConstant_
// REFLECT: "storage_format": "R32ui"
//
// MSL 4.1 6.13.3 lines 11876 to 11940 put no condition on where the texture comes from. The helper's parameter
// is declared with the R32ui image the entry point's texture has, through two levels of calls.
#include <metal_stdlib>
using namespace metal;
uint bump(texture2d<uint, access::read_write> t, uint2 id) { return t.atomic_fetch_add(id, uint4(1u)).x; }
uint twice(uint2 id, texture2d<uint, access::read_write> u) { return bump(u, id) + bump(u, id); }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]],
	uint2 id [[thread_position_in_grid]])
{ o[id.x] = twice(id, t); }
