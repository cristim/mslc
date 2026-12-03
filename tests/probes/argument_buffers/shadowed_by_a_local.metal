// EXPECT: error cannot be shadowed
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { { int r = 1; o[0] = float4(r); } o[1] = r.a.read(uint2(0)); }
