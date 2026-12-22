// EXPECT error (a threadgroup atomic_float given to an atomic_uint pointer parameter)
#include <metal_stdlib>
using namespace metal;
void put(threadgroup atomic_uint* r) { atomic_store_explicit(r, 9u, memory_order_relaxed); }
kernel void q8(device uint* o [[buffer(0)]]) { threadgroup atomic_float f; put(&f); o[0] = 0u; }
