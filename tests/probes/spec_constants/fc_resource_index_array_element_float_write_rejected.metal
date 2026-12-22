// EXPECT: error a write to a float or half colour texture whose [[texture]] index is a function constant
// An element of an array at a constant index has no known index either.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(array<texture2d<float, access::write>, 2> t [[texture(c)]]) { t[1].write(float4(1), uint2(0)); }
