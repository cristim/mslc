// EXPECT: error which does not follow the id
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a [[id(3)]]; texture2d<float> b [[id(1)]]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.a.read(uint2(0)); }
