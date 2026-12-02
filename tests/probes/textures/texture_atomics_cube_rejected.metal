// EXPECT: error is not a method of
// Negative control: a cube texture has no atomic methods in Apple's library (its compiler reports no member named
// atomic_fetch_add in texturecube), though the other kinds of texture have them.
#include <metal_stdlib>
using namespace metal;
kernel void k(texturecube<uint, access::read_write> t [[texture(0)]], uint3 id [[thread_position_in_grid]])
{ t.atomic_fetch_add(id.xy, id.z, uint4(1u)); }
