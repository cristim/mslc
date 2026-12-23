// EXPECT: error is not const
// A const buffer is not bound to a reference that may write it.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct T { M a; M b; };
kernel void k(const device T &s [[buffer(0)]]) { device M &r = s.a; r.k = 1; }
