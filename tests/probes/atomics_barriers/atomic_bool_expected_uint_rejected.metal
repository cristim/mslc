// EXPECT: error of the type the atomic holds, bool
// MSL 6.16.4.4: expected is a thread C*, and C of atomic_bool is bool.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_expected_uint_rejected(device uint* out [[buffer(0)]])
{
    threadgroup atomic_bool f;
    uint e = 0u;
    out[0] = atomic_compare_exchange_weak_explicit(&f, &e, true, memory_order_relaxed, memory_order_relaxed);
}
