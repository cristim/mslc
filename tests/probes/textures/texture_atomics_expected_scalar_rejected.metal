// EXPECT: error takes &expected, the address of a local uint4
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { uint e = 0; t.atomic_compare_exchange_weak(id, &e, uint4(1u)); }
