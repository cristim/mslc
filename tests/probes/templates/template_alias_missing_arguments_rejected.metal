// EXPECT: error too few template arguments
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> using W = vec<T, N>;
kernel void k(device float* out [[buffer(0)]]) { W<float> a = W<float>(1.0f); out[0] = a.x; }
