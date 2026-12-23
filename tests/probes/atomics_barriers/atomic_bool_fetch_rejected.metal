// EXPECT: error does not take an atomic_bool
// MSL 6.16.4.5: the fetch functions are for atomic_int, atomic_uint and atomic_float.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_fetch_rejected(device uint* out [[buffer(0)]])
{
    threadgroup atomic_bool f;
    out[0] = atomic_fetch_or_explicit(&f, true, memory_order_relaxed);
}
