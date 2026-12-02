// RUN: grid=32 local=16 cases=2
// A threadgroup struct with atomic members: the atomic functions take the address of each member.
#include <metal_stdlib>
using namespace metal;
struct T { atomic_uint n; atomic_int m; uint pad; };
kernel void tg(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    threadgroup T t;
    if (l == 0) { atomic_store_explicit(&t.n, 0u, memory_order_relaxed); atomic_store_explicit(&t.m, 0, memory_order_relaxed); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    atomic_fetch_add_explicit(&t.n, l + 1u, memory_order_relaxed);
    atomic_fetch_max_explicit(&t.m, int(l), memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[g] = atomic_load_explicit(&t.n, memory_order_relaxed) * 100u + uint(atomic_load_explicit(&t.m, memory_order_relaxed));
}
