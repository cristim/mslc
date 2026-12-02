// EXPECT: error atomic_store returns void and has no value
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { uint4 v = t.atomic_store(uint4(1u), id); }
