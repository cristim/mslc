// EXPECT: error its members are reached with "."
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; float v; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r->v; }
