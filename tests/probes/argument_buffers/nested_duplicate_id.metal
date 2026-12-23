// EXPECT: error the member "b" of argument buffer "r" (R) has id 3, which does not follow the id 3
#include <metal_stdlib>
using namespace metal;
struct In { texture2d<float> a [[id(3)]]; };
struct R { In in; texture2d<float> b [[id(3)]]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.b.read(uint2(0)); }
