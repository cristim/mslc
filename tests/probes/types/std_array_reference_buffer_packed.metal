// EXPECT: error of bool, packed vectors or matrices
// A device reference to an array of packed vectors is refused.
#include <metal_stdlib>
using namespace metal;
struct S { array<packed_float3, 4> p; };
static float f(device array<packed_float3, 4> &r) { return r[0].x; }
kernel void k(device S *s [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = f(s->p); }
