// EXPECT: error interpolation::perspective or
//
// MSL 2.18: P is one of two types.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<float4, float> c; };
fragment float4 f(In in [[stage_in]]) { return float4(0); }
