// EXPECT: valid and calls the S overload (contains OpFMul), or a loud error; never the int overload
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
float g(S s, float x) { return s.p[0] * x; }
float g(device float* p, int x) { return 7.0f; }
kernel void k(S s, device float* o [[buffer(5)]]) { o[0] = g(s, 1); }
