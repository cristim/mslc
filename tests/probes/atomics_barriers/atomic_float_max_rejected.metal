// EXPECT: error does not take an atomic_float
// Metal 3 has no min or max on atomic_float (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_max_rejected(device atomic_float* total [[buffer(0)]])
{
    atomic_fetch_max_explicit(total, 1.0f, memory_order_relaxed);
}
