// RUN: grid=32 local=16 cases=2
// A threadgroup array of atomics, and the atomic<T> spelling of atomic_int, atomic_uint and atomic_float.
#include <metal_stdlib>
using namespace metal;
kernel void tg(device uint* out [[buffer(0)]], device atomic<uint>* hits [[buffer(1)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    threadgroup atomic_int bins[4];
    threadgroup metal::atomic<uint> total;
    if (l < 4) { atomic_store_explicit(&bins[l], 0, memory_order_relaxed); }
    if (l == 0) { atomic_store_explicit(&total, 0u, memory_order_relaxed); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    atomic_fetch_add_explicit(&bins[l & 3u], int(l) + 1, memory_order_relaxed);
    atomic_fetch_add_explicit(&total, 1u, memory_order_relaxed);
    atomic_fetch_add_explicit(&hits[g & 3u], 1u, memory_order_relaxed);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[g] = uint(atomic_load_explicit(&bins[l & 3u], memory_order_relaxed)) * 100u
        + atomic_load_explicit(&total, memory_order_relaxed)
        + uint(sizeof(atomic<int>) + sizeof(atomic<uint>) + sizeof(atomic<float>) + sizeof(atomic_uint)) * 10000u;
}
