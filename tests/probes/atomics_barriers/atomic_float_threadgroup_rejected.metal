// EXPECT: error atomic_load_explicit takes an atomic_float in device memory only
// MSL 6.16.4.1 and 6.16.4.2: store and load support atomic_float only for device memory.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup_rejected(device float* out [[buffer(0)]])
{
    threadgroup atomic_float a;
    out[0] = atomic_load_explicit(&a, memory_order_relaxed);
}
