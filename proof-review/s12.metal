// EXPECT: valid (length 8) or a loud error; the file-scope f must not decide the length
#include <metal_stdlib>
using namespace metal;
struct S { device float4* p; };
constant float f[3] = { 1, 2, 3 };
kernel void k(S f, device float* o [[buffer(5)]]) { float t[sizeof(f.p[0]) / 2]; t[7] = 1; t[0] = f.p[0].x; o[0] = t[7] + t[0]; }
