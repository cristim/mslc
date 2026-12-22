// RUN: grid=64 local=8 cases=2
// acquire, release and acq_rel (MSL 6.16.1, Metal 4.1) on each thread's own threadgroup and device atomics, so
// the values do not depend on scheduling. Apple's compiler has to know Metal 4.1, or this is skipped.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_orders(device atomic_uint* d [[buffer(0)]], device uint* out [[buffer(1)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    threadgroup atomic_uint t[8];
    atomic_store_explicit(&t[l], g, memory_order_release, mem_flags::mem_threadgroup);
    atomic_store_explicit(&d[g], g * 3u, memory_order_release);
    uint a = atomic_exchange_explicit(&t[l], g + 1u, memory_order_acq_rel);
    uint b = atomic_exchange_explicit(&d[g], g + 2u, memory_order_acquire, mem_flags::mem_device);
    atomic_thread_fence(mem_flags::mem_device, memory_order_release);
    uint e = 0u;
    atomic_compare_exchange_weak_explicit(&t[l], &e, 9u, memory_order_acq_rel, memory_order_acquire);
    atomic_thread_fence(mem_flags::mem_device, memory_order_acquire);
    out[g] = a * 1000000u + b * 10000u + e * 100u + atomic_load_explicit(&d[g], memory_order_acquire);
}
