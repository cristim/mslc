// EXPECT error (the order is a conditional)
#include <metal_stdlib>
using namespace metal;
kernel void q12(device atomic_uint* d [[buffer(0)]], device uint* o [[buffer(1)]]) {
    o[0] = atomic_load_explicit(d, o[1] > 0u ? memory_order_acquire : memory_order_relaxed);
}
