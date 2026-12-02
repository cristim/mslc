// EXPECT: error ordinary value or place
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n[2]; uint x; };
kernel void k(device uint* o [[buffer(0)]], device C* c [[buffer(1)]]) { o[0] = c->n[1]; }
