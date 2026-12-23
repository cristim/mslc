// EXPECT: error returns decltype((...)), which is a reference
#include <metal_stdlib>
using namespace metal;
auto f(float x) -> decltype((x)) { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
