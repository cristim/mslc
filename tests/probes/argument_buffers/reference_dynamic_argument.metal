// EXPECT: error argument 1 of the call to "f" ("r.m[]") is an element of an array of structs
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct R { M m[3]; M one; };
float4 f(constant M& m) { return m.t.read(uint2(0)); }
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) { o[0] = f(r.m[i]); }
