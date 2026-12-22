// MS-22: interpolant, const type
#include <metal_interpolate>
struct In { float4 p [[position]]; interpolant<const float4, interpolation::perspective> a; };
fragment float4 f(In in [[stage_in]]) { return in.a.interpolate_at_center(); }
