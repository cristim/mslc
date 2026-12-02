// EXPECT: error is specialized twice with the same arguments
// Refs #416
#include <metal_stdlib>
using namespace metal;
template <typename T> struct P { T v; };
template <> struct P<int> { int v; };
template <> struct P<int> { int v; };
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
