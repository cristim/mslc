// MS-22: interpolant, struct member
#include <metal_interpolate>
using I = interpolant<float4, interpolation::perspective>; struct In { float4 p [[position]]; I a; I b; };
struct H { I x; };
fragment float4 f(In in [[stage_in]]) { H h = { in.a }; return h.x.interpolate_at_center(); }
