// EXPECT: valid
// DISASM: OpTypeImage %int 2D 0 0 0 2 R32i
// DISASM-MATCH: OpAtomicSMin %int
// DISASM-MATCH: OpAtomicSMax %int
// REFLECT: "storage_format": "R32i"
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<int, access::read_write> t [[texture(0)]], device int* o [[buffer(0)]], uint2 id [[thread_position_in_grid]])
{
	int4 low = t.atomic_fetch_min(id, int4(-5));
	int4 high = t.atomic_fetch_max(id, int4(-1));
	o[id.x] = low.x + high.x;
}
