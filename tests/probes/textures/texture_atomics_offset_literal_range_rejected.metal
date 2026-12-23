// EXPECT: error is outside -8 to 7
// MSL 4.1 6.13 line 11398: the offset is in the range -8 to +7.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]]) { t.atomic_fetch_add(int2(0), int2(8, 0), 1u); }
