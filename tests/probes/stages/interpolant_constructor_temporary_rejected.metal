// EXPECT: error declares a constructor
//
// The same for a temporary.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
struct S { float w; interpolant<float4, interpolation::perspective> x; S(float v) : w(v) {} };
fragment float4 f(In in [[stage_in]]) { return S(1.0).x.interpolate_at_center(); }
