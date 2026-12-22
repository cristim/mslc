// EXPECT valid (atomic_bool desired from float 0.5, int, half, uint)
#include <metal_stdlib>
using namespace metal;
kernel void q5(device uint* o [[buffer(0)]], device float* f [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    threadgroup atomic_bool b;
    atomic_store_explicit(&b, f[g], memory_order_release, mem_flags::mem_threadgroup);
    bool x = atomic_exchange_explicit(&b, 0.5f, memory_order_acq_rel);
    bool y = atomic_exchange_explicit(&b, half(f[g]), memory_order_acquire);
    bool e = o[g] != 0u;
    bool ok = atomic_compare_exchange_weak_explicit(&b, &e, o[g], memory_order_release, memory_order_acquire, mem_flags::mem_threadgroup);
    o[g] = uint(x) + uint(y) + uint(ok) + uint(e);
}
