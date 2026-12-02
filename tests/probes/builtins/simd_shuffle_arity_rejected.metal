// EXPECT: error simd_shuffle takes 2 arguments
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]]) { data[0] = simd_shuffle(data[0]); }
