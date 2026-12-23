// EXPECT: error has no specified size
//
// The same for the alignment of an expression.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { return float4(alignof(in.c)); }
