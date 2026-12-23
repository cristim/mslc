// EXPECT: error does not take an atomic_float
// MSL 6.16.4.5: add and sub are the only functions of an atomic_float that modify it arithmetically.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup_max_rejected(device float* out [[buffer(0)]])
{
    threadgroup atomic_float a;
    out[0] = atomic_fetch_max_explicit(&a, 1.0f, memory_order_relaxed);
}
