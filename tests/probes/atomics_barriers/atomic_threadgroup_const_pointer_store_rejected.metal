// EXPECT: error this pointer is to const
// MSL 4.3: a const threadgroup atomic pointer is only loaded from.
#include <metal_stdlib>
using namespace metal;
void f(const threadgroup atomic_uint* a) { atomic_store_explicit(a + 1, 1u, memory_order_relaxed); }
kernel void k(device uint* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ threadgroup atomic_uint t[4]; f(t); }
