// EXPECT: valid
// The compare-exchange loop of a threadgroup atomic_float add is a loop of its own, so a loop condition,
// increment or do-while condition that holds one keeps each OpLoopMerge in front of its header's branch.
// DISASM: OpLoopMerge
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup_in_loop_header(device uint* out [[buffer(0)]])
{
    threadgroup atomic_float a;
    atomic_exchange_explicit(&a, 0.0f, memory_order_relaxed);
    uint n = 0u;
    while (atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed) < 4.0f) { n++; }
    for (uint i = 0u; i < 2u; i += uint(atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed) >= 0.0f)) { n++; }
    do { n++; } while (atomic_fetch_sub_explicit(&a, 1.0f, memory_order_relaxed) > 2.0f);
    if (atomic_fetch_add_explicit(&a, 1.0f, memory_order_relaxed) > 0.0f) { n++; }
    out[0] = n;
}
