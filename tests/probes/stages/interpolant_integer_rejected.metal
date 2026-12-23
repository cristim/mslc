// EXPECT: error has to be written as float, half
//
// MSL 2.18: T is a floating-point scalar or vector.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<int, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { return float4(0); }
