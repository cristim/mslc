// EXPECT: error a lambda captures the pointer "out", which is changed after it
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { auto f = [=] { out[0] = 1.0f; }; out++; f(); }
