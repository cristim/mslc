// EXPECT valid (helper with early return, break, continue around the add, called in a loop condition)
#include <metal_stdlib>
using namespace metal;
float bump(threadgroup atomic_float& r, float v) {
    for (int i = 0; i < 3; ++i) {
        if (atomic_fetch_add_explicit(&r, v, memory_order_relaxed) > 5.0f) { return 1.0f; }
        if (atomic_fetch_sub_explicit(&r, v, memory_order_relaxed) > 4.0f) continue;
        if (v > 2.0f) break;
    }
    return atomic_fetch_add_explicit(&r, 0.0f, memory_order_relaxed);
}
kernel void q4(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    threadgroup atomic_float a; float n = 0.0f;
    while (bump(a, float(g)) < 1.0f) { n += 1.0f; }
    o[g] = n;
}
