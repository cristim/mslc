// EXPECT: error cannot have the format that needs
// An element of a texture array is not given a format of its own.
#include <metal_stdlib>
using namespace metal;
uint bump(texture2d<uint, access::read_write> t) { return t.atomic_fetch_add(uint2(0u), 1u).x; }
kernel void k(array<texture2d<uint, access::read_write>, 2> t [[texture(0)]], device uint* o [[buffer(0)]])
{ o[0] = bump(t[1]); }
