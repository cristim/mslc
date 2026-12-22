// EXPECT error (a texture two structs down: placeholder must not be laid out as data)
#include <metal_stdlib>
using namespace metal;
struct In { texture2d<float> t; }; struct Mid { In in; float f; };
struct R { texture2d<float> a; Mid m; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.m.f; }
