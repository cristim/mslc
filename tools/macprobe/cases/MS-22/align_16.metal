// MS-22: interpolant, align 16
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
static_assert(alignof(I) == 16, "align");
fragment float4 f(In in [[stage_in]]) { return in.a.interpolate_at_center(); }
