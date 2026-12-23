// EXPECT: error cannot be assigned
//
// MSL 2.18 allows initialisation only.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<float4, interpolation::perspective> a; interpolant<float4, interpolation::perspective> b; };
fragment float4 f(In in [[stage_in]]) { interpolant<float4, interpolation::perspective> c = in.a; c = in.b; return c.interpolate_at_center(); }
