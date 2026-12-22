// MS-22: interpolant, local array
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
fragment float4 f(In in [[stage_in]]) { I c[2] = { in.a, in.b }; return c[int(in.p.x) & 1].interpolate_at_center(); }
