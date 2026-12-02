// EXPECT: error takes an integer type
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]]) { data[gid] = float(simd_xor(float2(1.0f))); }
