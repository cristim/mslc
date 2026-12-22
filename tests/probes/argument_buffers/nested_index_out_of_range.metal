// EXPECT: error the index 3 is outside the array member "r.m" of 3
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; };
struct R { M m[3]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.m[3].t.read(uint2(0)); }
