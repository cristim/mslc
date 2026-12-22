// EXPECT: error needs a constant integer argument
// A member of a struct passed by value takes a literal index only.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
struct R { texture2d<float> a [[texture(c)]]; };
kernel void k(R r, device float4 *o [[buffer(0)]]) { o[0] = r.a.read(uint2(0)); }
