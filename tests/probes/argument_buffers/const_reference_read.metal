// EXPECT: valid
// Reading through const locals, and writing around them, stays.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct T { M a; M b; };
kernel void k(device T &s [[buffer(0)]], device float *o [[buffer(1)]]) {
    const device M &r = s.a; device M &w = s.b; w.k = r.k; o[0] = r.t.read(uint2(0)).x + r.k;
}
