// EXPECT: error takes a scalar or a vector of an 8, 16 or 32-bit
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]]) { data[gid] = float(simd_sum(long(gid))); }
