// EXPECT: error a lambda captures "count", an atomic or a pointer to one
#include <metal_stdlib>
using namespace metal;
kernel void k(device atomic_uint* count [[buffer(0)]]) { auto f = [&] { atomic_fetch_add_explicit(count, 1u, memory_order_relaxed); }; f(); }
