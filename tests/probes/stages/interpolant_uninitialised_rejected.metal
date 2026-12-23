// EXPECT: error has to be initialised as a copy
//
// MSL 2.18: a local interpolant is a copy of an input.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { interpolant<float4, interpolation::perspective> c; return c.interpolate_at_center(); }
