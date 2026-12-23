// EXPECT: error a lambda's init-capture by reference
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float a = 1.0f; auto f = [&r = a] { return r; }; out[0] = f(); }
