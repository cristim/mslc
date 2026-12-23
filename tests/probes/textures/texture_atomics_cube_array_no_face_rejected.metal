// EXPECT: error and the face and array index
// MSL 4.1 6.13.7 line 12722: a cube array fetch takes (coord, face, array, operand).
#include <metal_stdlib>
using namespace metal;
kernel void k(texturecube_array<uint, access::read_write> t [[texture(0)]], uint3 id [[thread_position_in_grid]])
{ t.atomic_fetch_add(id.xy, id.z, uint4(1u)); }
