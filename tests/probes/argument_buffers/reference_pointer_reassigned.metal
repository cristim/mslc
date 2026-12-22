// EXPECT: error the pointer "p" to an argument buffer struct is used as a value
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct R { M m[3]; M one; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { constant M* p = &r.one; p = &r.m[0]; o[0] = p->t.read(uint2(0)); }
