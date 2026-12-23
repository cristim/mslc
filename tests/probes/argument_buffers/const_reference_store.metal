// EXPECT: error declared const
// A const reference local keeps a writable buffer read only.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct T { M a; M b; };
kernel void k(device T &s [[buffer(0)]]) { const device M &r = s.a; r.k = 1; }
