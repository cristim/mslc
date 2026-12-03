// EXPECT: error a data member
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; float4 k; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.a.read(uint2(0)) * r.k; }
