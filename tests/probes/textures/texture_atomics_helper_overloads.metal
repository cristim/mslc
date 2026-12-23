// EXPECT: valid
// DISASM: OpTypeImage %int 2D 0 0 0 2 R32i
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %uint Buffer 0 0 0 2 R32ui
// DISASM: OpAtomicSMin %int
// DISASM: OpAtomicUMin %uint
// Two element types and a texel buffer through overloads of one helper name.
#include <metal_stdlib>
using namespace metal;
uint low(texture2d<uint, access::read_write> t, uint2 g) { return t.atomic_fetch_min(g, 1u).x; }
int low(texture2d<int, access::read_write> t, uint2 g) { return t.atomic_fetch_min(g, -1).x; }
uint low(texture_buffer<uint, access::read_write> t, uint2 g) { return t.atomic_fetch_min(g.x, 1u).x; }
kernel void k(texture2d<uint, access::read_write> u [[texture(0)]], texture2d<int, access::read_write> i [[texture(1)]], texture_buffer<uint, access::read_write> b [[texture(2)]],
  device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]]) { o[g.x] = low(u, g) + uint(low(i, g)) + low(b, g); }
