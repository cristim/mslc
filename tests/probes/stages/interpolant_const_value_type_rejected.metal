// EXPECT: error has to be written as float, half
//
// T carries no qualifier.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<const float, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { return float4(0); }
