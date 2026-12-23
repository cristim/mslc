// EXPECT: error is not const
// Nor is what a const local names.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct T { M a; M b; };
kernel void k(device T &s [[buffer(0)]]) { const device M *p = &s.a; device M *q = p; q->k = 1; }
