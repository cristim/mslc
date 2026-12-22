// EXPECT valid (the add in &&, ||, ?:, switch selector, case body, nested in its own operand)
#include <metal_stdlib>
using namespace metal;
kernel void q3(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    threadgroup atomic_float a; threadgroup atomic_float b[4];
    bool x = g > 1u && atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed) > 2.0f;
    bool y = x || atomic_fetch_sub_explicit(&a, 1.0f, memory_order_relaxed) > 2.0f;
    float z = y ? atomic_fetch_add_explicit(&b[g & 3u], 1.0f, memory_order_relaxed) : 3.0f;
    switch (uint(atomic_fetch_add_explicit(&a, z, memory_order_relaxed)) & 3u) {
        case 0u: z += atomic_fetch_add_explicit(&a, atomic_fetch_sub_explicit(&b[1], z, memory_order_relaxed), memory_order_relaxed);
        case 1u: z += 1.0f; break;
        default: if (x) { z = atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed); break; } z = 0.0f;
    }
    o[g] = z;
}
