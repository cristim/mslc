// EXPECT error (a threadgroup atomic_uint pointer local given an atomic_bool)
#include <metal_stdlib>
using namespace metal;
kernel void q6(device uint* o [[buffer(0)]]) {
    threadgroup atomic_bool f;
    threadgroup atomic_uint* p = &f;
    o[0] = atomic_load_explicit(p, memory_order_relaxed);
}
