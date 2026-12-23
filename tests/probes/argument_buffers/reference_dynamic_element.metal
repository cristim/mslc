// EXPECT: error is bound to an element of an array of structs chosen by a value that is not a literal
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; float k; };
struct R { M m[3]; M one; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) { constant M& m = r.m[i]; o[0] = m.t.read(uint2(0)); }
