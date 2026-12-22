// EXPECT: error is used by more than one parameter
// MSL specification 5.2.1: a member and a parameter at one index.
#include <metal_stdlib>
using namespace metal;
struct S { device float* p [[buffer(1)]]; };
kernel void k(S s, device float* o [[buffer(1)]]) { o[0] = s.p[0]; }
