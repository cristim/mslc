// EXPECT: error is a conditional whose arms have side effects or can trap
// Both arms of a pointer conditional are evaluated, so an arm that assigns is refused.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_conditional_effects_rejected(device float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                                       uint g [[thread_position_in_grid]])
{
    uint c = 0;
    device float* p = g % 2 ? in + (c = 1) : in + 8;
    out[g] = p[0] + float(c);
}
