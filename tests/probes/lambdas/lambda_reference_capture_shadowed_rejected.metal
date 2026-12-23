// EXPECT: error is called where that name is another variable
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]]) { float a = 1.0f; auto f = [&] { return a; }; { float a = 2.0f; out[1] = a; out[0] = f(); } }
