// EXPECT: error is not the type and address space of parameter "m"
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct R { M m[3]; M one; };
float4 f(constant M& m) { return m.t.read(uint2(0)); }
kernel void k(device R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = f(r.one); }
