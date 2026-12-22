// EXPECT: error atomic_store takes a uint4 or a number as its value
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { t.atomic_store(id, uint4(1u)); }
