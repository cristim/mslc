// EXPECT error: the atomic is in a template helper and nothing else marks t
#include <metal_stdlib>
using namespace metal;
template <typename T> T bump(texture2d<T, access::read_write> t, uint2 g) { return t.atomic_fetch_add(g, T(1)).x; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]]) { o[g.x] = bump(t, g); }
