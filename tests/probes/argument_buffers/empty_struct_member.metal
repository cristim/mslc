// EXPECT: error is an empty struct
#include <metal_stdlib>
using namespace metal;
struct E {};
struct R { texture2d<float> t; E e; float f; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.f; }
