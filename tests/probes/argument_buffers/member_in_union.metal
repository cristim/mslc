// EXPECT: error which an argument buffer cannot contain
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; union { float f; int i; }; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r.f; }
