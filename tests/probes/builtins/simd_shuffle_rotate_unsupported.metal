// EXPECT: error is not a builtin mslc recognises
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]]) { data[gid] = simd_shuffle_rotate_up(data[gid], 1); }
