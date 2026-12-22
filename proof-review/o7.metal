// EXPECT error (a threadgroup atomic_uint reference parameter given a scalar atomic_bool)
#include <metal_stdlib>
using namespace metal;
void put(threadgroup atomic_uint& r) { atomic_store_explicit(&r, 9u, memory_order_relaxed); }
kernel void q7(device uint* o [[buffer(0)]]) { threadgroup atomic_bool f; put(f); o[0] = 0u; }
