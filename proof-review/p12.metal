// EXPECT valid, with OpAtomicSMin and no OpAtomicUMin: a signed threadgroup atomic through a pointer with an offset
#include <metal_stdlib>
using namespace metal;
void f(threadgroup atomic_int* a) { atomic_fetch_min_explicit(a, -1, memory_order_relaxed); atomic_fetch_min_explicit(a + 1, -2, memory_order_relaxed); }
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ threadgroup atomic_int t[4]; f(&t[1]); f(t); }
