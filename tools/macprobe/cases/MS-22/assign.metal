// MS-22: interpolant, assign
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
fragment float4 f(In in [[stage_in]]) { I c = in.a; c = in.b; return c.interpolate_at_center(); }
