// EXPECT: error a struct converts to another form of itself only
//
// MSL 2.18: an interpolant does not convert to T.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { float4 v = in.c; return v; }
