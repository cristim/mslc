// EXPECT: error method of an access::read_write texture of int or uint only
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<ushort, access::read_write> t [[texture(0)]], uint2 id [[thread_position_in_grid]]) { t.atomic_fetch_or(id, ushort4(1)); }
