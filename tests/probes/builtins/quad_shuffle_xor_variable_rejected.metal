// EXPECT: error takes an integer literal from 0 to 3
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]]) { data[gid] = quad_shuffle_xor(data[gid], ushort(gid)); }
