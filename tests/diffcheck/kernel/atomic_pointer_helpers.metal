// RUN: grid=64 local=16 cases=2
// Device and threadgroup atomic pointers and references as helper parameters and locals (MSL 2.6): every
// thread increments shared counters through helpers, on whole variables, array elements and two objects.
#include <metal_stdlib>
using namespace metal;
void add(device atomic_uint* a, uint n) { atomic_fetch_add_explicit(a, n, memory_order_relaxed); }
void add_ref(device atomic_uint& a, uint n) { add(&a, n); }
void tadd(threadgroup atomic_uint* a, uint n) { atomic_fetch_add_explicit(a, n, memory_order_relaxed); }
void tadd_next(threadgroup atomic_uint* a, uint n) { tadd(a + 1, n); }
void tadd_ref(threadgroup atomic_uint& a, uint n) { atomic_fetch_add_explicit(&a, n, memory_order_relaxed); }
kernel void atomic_pointer_helpers(device atomic_uint* hits [[buffer(0)]], device atomic_uint* other [[buffer(1)]],
    device uint* out [[buffer(2)]], uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]],
    uint tg [[threadgroup_position_in_grid]])
{
    threadgroup atomic_uint total;
    threadgroup atomic_uint bins[4];
    if (l == 0) { atomic_store_explicit(&total, 0u, memory_order_relaxed); }
    if (l < 4) { atomic_store_explicit(&bins[l], 0u, memory_order_relaxed); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    add(hits, 1u);
    add(&hits[1], g);
    add(other + 2, 2u);
    add_ref(other[3], l);
    device atomic_uint* p = hits + 2;
    add(p, 3u);
    device atomic_uint& r = other[g & 1u];
    add_ref(r, 1u);
    tadd(&total, g);
    tadd(bins, 1u);
    tadd(&bins[l & 3u], 10u);
    tadd_next(bins, 100u);
    tadd_ref(bins[2], 1000u);
    tadd_ref(total, 5u);
    threadgroup atomic_uint* q = &bins[3];
    tadd(q, 7u);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[g] = atomic_load_explicit(&total, memory_order_relaxed) * 10000u
        + atomic_load_explicit(&bins[l & 3u], memory_order_relaxed) + tg;
}
