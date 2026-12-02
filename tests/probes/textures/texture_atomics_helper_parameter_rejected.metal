// EXPECT: error needs a texture parameter of the entry point itself
#include <metal_stdlib>
using namespace metal;
uint bump(texture2d<uint, access::read_write> t, uint2 id) { return t.atomic_fetch_add(id, uint4(1u)).x; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { o[0] = bump(t, id); }
