// EXPECT: error the member "r.m[].t" of an argument buffer is in an array of structs indexed by a value that is not a literal
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t; };
struct R { M m[3]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], uint i [[thread_position_in_grid]]) { o[0] = r.m[i].t.read(uint2(0)); }
