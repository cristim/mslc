// EXPECT: error a lambda uses "base" of the enclosing function without capturing it
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float base = 2.0f; auto f = [](float x) { return x + base; }; out[0] = f(1.0f); }
