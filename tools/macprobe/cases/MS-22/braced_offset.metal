// MS-22: interpolant, braced offset
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
fragment float4 f(In in [[stage_in]]) { return in.a.interpolate_at_offset({0.5f, 0.25f}); }
