// EXPECT valid (side effects: pointer index, operand and auto/sizeof contexts evaluate once)
#include <metal_stdlib>
using namespace metal;
kernel void q14(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    threadgroup atomic_float a[4]; uint i = 0u; float v = 1.0f;
    auto r = atomic_fetch_sub_explicit(&a[i++], v++, memory_order_relaxed);
    float s[2] = { atomic_fetch_add_explicit(a + i, v, memory_order_relaxed), r };
    s[i] += atomic_fetch_add_explicit(&a[2], s[0], memory_order_relaxed);
    o[g] = s[0] + s[1] + v + float(i) + float(sizeof(atomic_fetch_add_explicit(&a[0], 1.0f, memory_order_relaxed)));
}
