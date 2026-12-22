// MS-22: interpolant, constructor omits member
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
struct S { float w; I x; S(float g) : w(g) {} };
fragment float4 f(In in [[stage_in]]) { S c(1.0f); return c.x.interpolate_at_center(); }
