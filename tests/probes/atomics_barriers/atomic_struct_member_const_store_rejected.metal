// EXPECT: error is const
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
kernel void k(device uint* o [[buffer(0)]], device const C* c [[buffer(1)]]) { atomic_fetch_add_explicit(&c->n, 1u, memory_order_relaxed); o[0] = c->x; }
