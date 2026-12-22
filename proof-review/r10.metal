// EXPECT error (ids: k takes 5 to 7 as an array, so id 7 collides)
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t; float k[3] [[id(5)]]; int h [[id(7)]]; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.k[0] + float(r.h); }
