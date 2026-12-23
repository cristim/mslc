// EXPECT: error "r.in.t" is a texture2d
#include <metal_stdlib>
using namespace metal;
struct In { texture2d<float> t; };
struct R { In in; In other; };
kernel void k(device R& r [[buffer(0)]]) { r.in.t = r.other.t; }
