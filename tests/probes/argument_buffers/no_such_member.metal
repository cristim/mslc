// EXPECT: error has no member
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.b.read(uint2(0)); }
