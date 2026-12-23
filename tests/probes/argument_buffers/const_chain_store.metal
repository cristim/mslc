// EXPECT: error declared const
// And a reference bound to a const reference, with a pointer in the struct.
#include <metal_stdlib>
using namespace metal;
struct P { device float *p; int n; };
struct T { texture2d<float> t; P a; };
kernel void k(device T &s [[buffer(0)]]) { const device T &w = s; const device P &r = w.a; r.n = 1; }
