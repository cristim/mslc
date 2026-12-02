// EXPECT: error the coordinate of atomic_store has to be a uint2 or a ushort2
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]]) { t.atomic_store(id, uint4(1u)); }
