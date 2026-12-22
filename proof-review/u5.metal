// EXPECT valid, three copies of both (1,0), (0,1) and (0,0): swapped arguments must not share a copy
#include <metal_stdlib>
using namespace metal;
uint both(texture2d<uint, access::read_write> a, texture2d<uint, access::read_write> b, uint2 g) { return a.read(g).x - b.read(g).x; }
kernel void k(texture2d<uint, access::read_write> c [[texture(0)]], texture2d<uint, access::read_write> p [[texture(1)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ c.atomic_fetch_add(g, 1u); o[g.x] = both(c, p, g) + both(p, c, g) + both(p, p, g); }
