// EXPECT: error a lambda that refers to "sum" of its function
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float sum = 0.0f; auto add = [&] { sum += 1.0f; }; auto twice = [&] { add(); add(); }; twice(); out[0] = sum; }
