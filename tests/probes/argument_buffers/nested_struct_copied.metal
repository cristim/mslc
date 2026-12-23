// EXPECT: error the member "r.in" of an argument buffer is a struct
#include <metal_stdlib>
using namespace metal;
struct In { texture2d<float> t; };
struct R { In in; device float4* p; };
kernel void k(constant R& r [[buffer(0)]]) { In copy = r.in; r.p[0] = copy.t.read(uint2(0)); }
