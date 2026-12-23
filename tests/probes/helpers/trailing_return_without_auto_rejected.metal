// EXPECT: error has a trailing return type, which needs "auto" before its name
#include <metal_stdlib>
using namespace metal;
float f(float x) -> float { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
