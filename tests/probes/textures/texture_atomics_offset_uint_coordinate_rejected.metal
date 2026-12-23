// EXPECT: error with an offset has to be an int2
// MSL 4.1 6.13.3 line 11934: the form with an offset takes an int2 coordinate.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]]) { t.atomic_fetch_add(uint2(0u), int2(1), 1u); }
