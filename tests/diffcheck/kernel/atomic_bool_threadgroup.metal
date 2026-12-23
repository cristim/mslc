// RUN: grid=64 local=16 cases=2
// atomic_bool in threadgroup memory (MSL 2.6, 6.16.4): each thread runs a chain on its own element, and of all
// the threads of a group that exchange one shared flag exactly one reads false.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_chain(device uint* out [[buffer(0)]], device atomic_uint* winners [[buffer(1)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    threadgroup atomic_bool mine[16];
    threadgroup atomic<bool> shared_flag;
    if (l == 0) { atomic_store_explicit(&shared_flag, false, memory_order_relaxed); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (!atomic_exchange_explicit(&shared_flag, true, memory_order_relaxed)) {
        atomic_fetch_add_explicit(&winners[0], 1u, memory_order_relaxed);
    }
    atomic_store_explicit(&mine[l], (g & 1u) != 0u, memory_order_relaxed);
    bool first = atomic_load_explicit(&mine[l], memory_order_relaxed);
    bool old = atomic_exchange_explicit(&mine[l], (g & 2u) != 0u, memory_order_relaxed);
    bool expected = (g & 4u) != 0u;
    bool ok = atomic_compare_exchange_weak_explicit(&mine[l], &expected, true,
        memory_order_relaxed, memory_order_relaxed);
    // A weak exchange may fail spuriously, so its result counts only where the comparison must fail.
    bool mismatch = ((g & 2u) != 0u) != ((g & 4u) != 0u);
    out[g] = (first ? 1u : 0u) + (old ? 2u : 0u) + (mismatch && ok ? 4u : 0u) + (mismatch && expected ? 8u : 0u);
}
