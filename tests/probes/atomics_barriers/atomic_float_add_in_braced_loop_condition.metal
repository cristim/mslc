// EXPECT: valid
// A braced list in a loop condition holds the compare-exchange loop of a threadgroup atomic_float add, so the
// condition is split before OpLoopMerge as for &&.
// DISASM: OpLoopMerge
#include <metal_stdlib>
using namespace metal;
kernel void q1(device uint* o [[buffer(0)]]) {
    threadgroup atomic_float a;
    uint n = 0u;
    while (float{ atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed) } < 4.0f) { n++; }
    while (float2{ atomic_fetch_sub_explicit(&a, 1.0f, memory_order_relaxed), 0.0f }.x > 0.0f) { n++; }
    o[0] = n;
}
