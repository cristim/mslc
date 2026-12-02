// EXPECT: error ordinary value or place
// Apple: assigning to 'uint' from incompatible type 'device metal::atomic_uint'.
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
kernel void k(device uint* o [[buffer(0)]], device C* c [[buffer(1)]]) { o[0] = c->n; }
