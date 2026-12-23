// EXPECT: error only valid as a member of a fragment
//
// MSL 2.18: an interpolant is a fragment input.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct Out { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
vertex Out v(uint i [[vertex_id]]) { Out o = {}; return o; }
