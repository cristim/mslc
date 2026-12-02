// EXPECT: error ordinary value or place
// Apple: no viable overloaded '='.
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
kernel void k(device uint* o [[buffer(0)]], device C* c [[buffer(1)]]) { c->n = 1u; o[0] = c->x; }
