// EXPECT: error a lambda that refers to "sum" of its function
#include <metal_stdlib>
using namespace metal;
template <typename F> void apply(F f) { f(1.0f); }
kernel void k(device float* out [[buffer(0)]]) { float sum = 0.0f; auto add = [&](float x) { sum += x; }; apply(add); out[0] = sum; }
