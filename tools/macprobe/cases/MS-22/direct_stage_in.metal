// MS-22: interpolant, direct stage in
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
fragment float4 f(I c [[stage_in]]) { return c.interpolate_at_center(); }
