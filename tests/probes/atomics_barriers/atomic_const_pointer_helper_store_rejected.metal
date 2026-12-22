// EXPECT: error only atomic_load_explicit reads it
#include <metal_stdlib>
using namespace metal;
void set(const device atomic_uint* a) { atomic_store_explicit(a, 1u, memory_order_relaxed); }
kernel void atomic_const_pointer_helper_store_rejected(device atomic_uint* p [[buffer(0)]]) { set(p); }
