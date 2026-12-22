// EXPECT: error a generic lambda (an "auto" parameter) is not lowered
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { auto f = [](auto x) { return x; }; out[0] = f(1.0f); }
