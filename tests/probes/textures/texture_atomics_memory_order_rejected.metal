// EXPECT: error atomic_fetch_or takes a uint2 or ushort2 coordinate and the value, and no memory order
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { t.atomic_fetch_or(id, uint4(1u), memory_order_relaxed); }
