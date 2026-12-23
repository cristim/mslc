// EXPECT: error points at atomic_bool
// atomic_uint and atomic_bool are different types (MSL 2.6).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_uint_bool_helper_local_rejected(device atomic_uint* n [[buffer(0)]])
{
    device atomic_bool* p = &n[1];
    atomic_store_explicit(p, true, memory_order_relaxed);
}
