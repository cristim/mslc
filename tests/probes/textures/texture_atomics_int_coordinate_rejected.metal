// EXPECT: error the coordinate of atomic_fetch_or has to be a uint2 or a ushort2
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { t.atomic_fetch_or(int2(id), uint4(1u)); }
