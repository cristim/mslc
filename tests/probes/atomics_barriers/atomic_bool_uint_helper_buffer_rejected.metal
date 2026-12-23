// EXPECT: error points at atomic_uint
// atomic_bool and atomic_uint are different types (MSL 2.6), though both are 4 bytes.
#include <metal_stdlib>
using namespace metal;
void put(device atomic_uint* p) { atomic_store_explicit(p, 9u, memory_order_relaxed); }
kernel void atomic_bool_uint_helper_buffer_rejected(device atomic_bool* f [[buffer(0)]]) { put(f); }
