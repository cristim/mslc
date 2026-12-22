// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// A helper copy is chosen by the array length and the image format together.
#include <metal_stdlib>
using namespace metal;
uint sum(thread uint* p, texture2d<uint, access::read_write> t, uint2 g) { p[0] += 1u; return p[0] + t.read(g).x; }
kernel void k(texture2d<uint, access::read_write> c [[texture(0)]], texture2d<uint, access::read_write> p [[texture(1)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ uint a[2] = { 1u, 2u }; uint b[3] = { 1u, 2u, 3u }; c.atomic_fetch_add(g, 1u);
  o[g.x] = sum(a, p, g) + sum(a, c, g) + sum(b, c, g) + sum(a, c, g); }
