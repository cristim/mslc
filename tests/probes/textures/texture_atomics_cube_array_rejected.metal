// EXPECT: error is not a method of
// Negative control: a cube array texture has no atomic methods either.
#include <metal_stdlib>
using namespace metal;
kernel void k(texturecube_array<uint, access::read_write> t [[texture(0)]], uint3 id [[thread_position_in_grid]])
{ t.atomic_fetch_add(id.xy, 0u, id.z, uint4(1u)); }
