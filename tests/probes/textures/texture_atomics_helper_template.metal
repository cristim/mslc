// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// An atomic in a template helper marks the texture it is given.
#include <metal_stdlib>
using namespace metal;
template <typename T> T bump(texture2d<T, access::read_write> t, uint2 g) { return t.atomic_fetch_add(g, T(1)).x; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]]) { o[g.x] = bump(t, g); }
