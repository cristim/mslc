// RUN: grid=64 local=16 cases=2
// A threadgroup atomic_float (add and sub are Metal 4.1, so an older Apple compiler skips this). The sum of all
// threads' small integers is exact in a float whatever the order, and each thread's own chain is in order.
#include <metal_stdlib>
using namespace metal;
float bump(threadgroup atomic_float* p, float v) { return atomic_fetch_add_explicit(p, v, memory_order_relaxed); }
kernel void atomic_float_sum(device float* out [[buffer(0)]], device float* sum [[buffer(1)]],
    threadgroup atomic_float* own [[threadgroup(0)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]],
    uint group [[threadgroup_position_in_grid]])
{
    threadgroup atomic_float total;
    if (l == 0) { atomic_exchange_explicit(&total, 0.5f, memory_order_relaxed); }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    bump(&total, float(g & 31u));
    atomic_fetch_sub_explicit(&total, 0.25f, memory_order_relaxed);
    atomic_exchange_explicit(&own[l], float(g), memory_order_relaxed);
    float a = bump(&own[l], 2.0f);
    float b = atomic_exchange_explicit(&own[l], -0.0f, memory_order_relaxed);
    float e = 0.0f;
    // +0 against -0: no write, and success is reported (atomic_float_compare.metal); the exchange is weak, so
    // only the memory and expected are read.
    atomic_compare_exchange_weak_explicit(&own[l], &e, 7.0f, memory_order_relaxed, memory_order_relaxed);
    out[g] = a * 10000.0f + b * 100.0f + atomic_exchange_explicit(&own[l], 0.0f, memory_order_relaxed)
        + float(as_type<uint>(e) >> 31);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    if (l == 0) { sum[group] = atomic_fetch_add_explicit(&total, 0.0f, memory_order_relaxed); }
}
