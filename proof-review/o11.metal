// EXPECT error (fetch_add on a const pointer to a threadgroup atomic_float)
#include <metal_stdlib>
using namespace metal;
float get(const threadgroup atomic_float* p) { return atomic_fetch_add_explicit(p, 1.0f, memory_order_relaxed); }
kernel void q11(device float* o [[buffer(0)]]) { threadgroup atomic_float a; o[0] = get(&a); }
