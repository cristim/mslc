// EXPECT: error converting a lambda to a function pointer is not lowered
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { auto f = +[](float x) { return x; }; out[0] = f(1.0f); }
