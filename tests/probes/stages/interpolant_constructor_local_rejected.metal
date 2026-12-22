// EXPECT: error declares a constructor
//
// A constructor that sets no interpolant member would leave it naming the first input.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
struct S { float w; interpolant<float4, interpolation::perspective> x; S(float v) : w(v) {} };
fragment float4 f(In in [[stage_in]]) { S s(1.0); return s.x.interpolate_at_center(); }
