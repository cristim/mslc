// EXPECT: error takes no sampling and interpolation attribute
//
// MSL 5.4: an interpolant member takes no sampling attribute.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<float4, interpolation::perspective> c [[centroid_perspective]]; };
fragment float4 f(In in [[stage_in]]) { return in.c.interpolate_at_center(); }
