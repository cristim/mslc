// EXPECT: error a lambda at program scope is not lowered
#include <metal_stdlib>
using namespace metal;
constant auto f = [](float x) { return x; };
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
