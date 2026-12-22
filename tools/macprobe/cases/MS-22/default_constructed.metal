// MS-22: interpolant, default constructed
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
fragment float4 f(In in [[stage_in]]) { I c; c = in.a; return c.interpolate_at_center(); }
