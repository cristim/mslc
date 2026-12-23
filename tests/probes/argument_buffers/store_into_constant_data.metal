// EXPECT: error constant address space or declared const
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; float k; };
kernel void k(constant R& r [[buffer(0)]]) { r.k = 1.0; }
