// EXPECT: valid
// DISASM-MATCH: OpTypeImage %uint 1D 0 0 0 2 R32ui
// DISASM-MATCH: OpTypeImage %uint 1D 0 1 0 2 R32ui
// DISASM-MATCH: OpTypeImage %uint 2D 0 1 0 2 R32ui
// DISASM-MATCH: OpTypeImage %uint 3D 0 0 0 2 R32ui
// DISASM-MATCH: OpTypeImage %uint Buffer 0 0 0 2 R32ui
// DISASM-MATCH: OpTypeImage %uint Cube 0 0 0 2 R32ui
// A layer or face is one more argument, as for write, and an int layer converts.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture1d<uint, access::read_write> t1 [[texture(0)]],
	texture1d_array<uint, access::read_write> t1a [[texture(1)]],
	texture2d_array<uint, access::read_write> t2a [[texture(2)]],
	texture3d<uint, access::read_write> t3 [[texture(3)]],
	texture_buffer<uint, access::read_write> tb [[texture(4)]],
	texturecube<uint, access::read_write> tc [[texture(5)]],
	device uint* o [[buffer(0)]], uint3 id [[thread_position_in_grid]])
{
	uint x = t1.atomic_fetch_add(id.x, uint4(1u)).x;
	x += t1a.atomic_fetch_add(id.x, id.y, uint4(1u)).x;
	x += t2a.atomic_fetch_add(id.xy, int(id.z), uint4(1u)).x;
	x += t3.atomic_fetch_add(id, uint4(1u)).x;
	x += tb.atomic_fetch_add(id.x, uint4(1u)).x;
	x += tc.atomic_fetch_add(id.xy, id.z, uint4(1u)).x;
	o[id.x] = x;
}
