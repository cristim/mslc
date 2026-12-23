// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %uint 2D 0 0 0 2 Unknown
// auto helpers, emitted where first called, with both formats.
#include <metal_stdlib>
using namespace metal;
auto inner(texture2d<uint, access::read_write> t, uint2 g) { return t.read(g).x; }
auto outer(uint2 g, texture2d<uint, access::read_write> t) { return inner(t, g) + 1u; }
kernel void k(texture2d<uint, access::read_write> p [[texture(0)]], texture2d<uint, access::read_write> c [[texture(1)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ uint a = outer(g, p); c.atomic_fetch_add(g, 1u); o[g.x] = a + outer(g, c) + inner(c, g) + inner(p, g); }
