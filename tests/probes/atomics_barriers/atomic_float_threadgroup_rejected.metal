// EXPECT: error Metal 3 takes an atomic_float in device memory only
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup_rejected(device float* out [[buffer(0)]])
{
    threadgroup atomic_float a;
    out[0] = atomic_load_explicit(&a, memory_order_relaxed);
}
