// EXPECT valid (mem_none and an imageblock flag with acquire/release: semantics 0, never a bare order bit)
#include <metal_stdlib>
using namespace metal;
kernel void q9(device atomic_uint* d [[buffer(0)]], device uint* o [[buffer(1)]]) {
    atomic_store_explicit(d, 1u, memory_order_release, mem_flags::mem_none);
    uint e = 0u;
    atomic_compare_exchange_weak_explicit(d, &e, 1u, memory_order_acq_rel, memory_order_acquire, mem_flags::mem_threadgroup_imageblock);
    o[0] = atomic_load_explicit(d, memory_order_acquire, mem_flags::mem_none) + e;
}
