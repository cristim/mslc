// EXPECT: error which is in the constant address space or declared const
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float a = 1.0f; auto f = [a] { a = 2.0f; return a; }; out[0] = f(); }
