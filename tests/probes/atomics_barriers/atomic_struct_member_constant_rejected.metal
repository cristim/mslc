// EXPECT: error constant address space
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
kernel void k(device uint* o [[buffer(0)]], constant C& c [[buffer(1)]]) { o[0] = atomic_fetch_add_explicit(&c.n, 1u, memory_order_relaxed); }
