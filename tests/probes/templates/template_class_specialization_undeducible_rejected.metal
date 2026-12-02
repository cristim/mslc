// EXPECT: error is not deducible from its arguments
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <typename T> struct P { T v; };
template <typename T, typename U> struct P<T> { T v; };
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
