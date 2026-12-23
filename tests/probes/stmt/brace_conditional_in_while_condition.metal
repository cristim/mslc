// EXPECT: valid
// A && inside a braced list in a loop condition splits the header, so OpLoopMerge goes in front of it.
// DISASM: OpLoopMerge
#include <metal_stdlib>
using namespace metal;
kernel void brace_conditional_in_while_condition(device uint* o [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    uint n = 0u;
    while (float{ (g > 1u && o[n] > 2u) ? 1.0f : 0.0f } > 0.5f) { n++; }
    o[0] = n;
}
