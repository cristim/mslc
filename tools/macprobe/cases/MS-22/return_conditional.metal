// MS-22: interpolant, return conditional
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
static I pick(In i, bool u) { return u ? i.a : i.b; }
fragment float4 f(In in [[stage_in]]) { return pick(in, in.p.x > 4.0f).interpolate_at_center(); }
