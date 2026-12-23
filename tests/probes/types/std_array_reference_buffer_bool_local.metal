// EXPECT: error of bool, packed vectors or matrices
// A local device reference to an array of bool in a buffer is refused.
#include <metal_stdlib>
using namespace metal;
struct S { array<bool, 4> b; };
kernel void k(device S *s [[buffer(0)]]) { device array<bool, 4> &r = s->b; r[0] = true; }
