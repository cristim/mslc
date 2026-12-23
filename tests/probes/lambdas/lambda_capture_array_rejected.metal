// EXPECT: error a lambda captures "a", a pointer or an array
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float a[2] = { 1.0f, 2.0f }; auto f = [=] { return a[0]; }; out[0] = f(); }
