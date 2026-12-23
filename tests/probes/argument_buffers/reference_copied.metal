// EXPECT: error the member "r.one" of an argument buffer is a struct
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct R { M m[3]; M one; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { constant M& m = r.one; M copy = m; o[0] = copy.t.read(uint2(0)); }
