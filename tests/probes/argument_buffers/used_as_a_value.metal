// EXPECT: error used as a value
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; };
float4 fetch(constant R& r) { return r.a.read(uint2(0)); }
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = fetch(r); }
