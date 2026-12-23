// EXPECT: error the member "in.y" of argument buffer "r" (R) has id
#include <metal_stdlib>
using namespace metal;
struct In { float x [[id(2)]]; float y [[id(1)]]; };
struct R { texture2d<float> t; In in; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.in.y; }
