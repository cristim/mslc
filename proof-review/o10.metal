// EXPECT valid (a fragment function with acquire/release on device atomics, no flags)
#include <metal_stdlib>
using namespace metal;
fragment float4 q10(device atomic_uint* d [[buffer(0)]], device atomic_float* f [[buffer(1)]]) {
    atomic_store_explicit(d, 1u, memory_order_release);
    float a = atomic_exchange_explicit(f, 1.0f, memory_order_acq_rel);
    float b = atomic_load_explicit(f, memory_order_acquire); float e = b;
    atomic_compare_exchange_weak_explicit(f, &e, a, memory_order_relaxed, memory_order_acquire);
    atomic_store_explicit(f, e, memory_order_release, mem_flags::mem_texture);
    return float4(a, b, e, 1.0f);
}
