// EXPECT: valid
// fetch_sub alone in a while and a for condition splits each loop header, as fetch_add does.
// DISASM: OpLoopMerge
#include <metal_stdlib>
using namespace metal;
kernel void q2(device uint* o [[buffer(0)]]) {
    threadgroup atomic_float a;
    uint n = 0u;
    while (metal::atomic_fetch_sub_explicit(&a, 1.0f, memory_order_relaxed) > 0.0f) { n++; }
    for (; atomic_fetch_sub_explicit(&a, 1.0f, memory_order_relaxed) > 0.0f; ) { n++; }
    o[0] = n;
}
