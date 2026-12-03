// EXPECT: error an array of pointers
#include <metal_stdlib>
using namespace metal;
struct R { device float* p[2]; texture2d<float> t; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.t.read(uint2(0)); }
