// EXPECT: error: attribute on the struct parameter itself
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; };
kernel void k(S s [[buffer(0)]]) { s.p[0] = 1; }
