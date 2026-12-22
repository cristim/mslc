// EXPECT: error: a member's index clashes with an ordinary parameter's
#include <metal_stdlib>
using namespace metal;
struct S { device float* p [[buffer(1)]]; };
kernel void k(S s, device float* o [[buffer(1)]]) { o[0] = s.p[0]; }
