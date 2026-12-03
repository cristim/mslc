// EXPECT: error pointer to an argument buffer
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> a; };
struct R { device T* t; texture2d<float> b; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.b.read(uint2(0)); }
