// EXPECT: error has to be written as float, half
//
// T is not atomic.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<atomic_float, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { return float4(0); }
