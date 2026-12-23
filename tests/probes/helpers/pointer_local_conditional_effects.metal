// EXPECT: valid
// DISASM: OpSelectionMerge
// DISASM-MATCH: OpPhi %ulong
// DISASM-NOT: OpSelect %ulong
// An arm that assigns runs only when it is the one chosen.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_conditional_effects(device float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                              uint g [[thread_position_in_grid]])
{
    uint c = 0;
    device float* p = g % 2 ? in + (c = 1) : in + 8;
    out[g] = p[0] + float(c);
}
