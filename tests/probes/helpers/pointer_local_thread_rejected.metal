// EXPECT: error the initialiser of the pointer "pick" is not a pointer into an array
// A thread pointer local into a local array is refused when initialized from &local[i] or a conditional until those forms are lowered.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_thread_rejected(device float* out [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    float local[8];
    for (uint i = 0; i < 8; ++i) { local[i] = float(i); }
    thread float* pick = gid > 1 ? &local[1] : &local[5];
    out[gid] = pick[1];
}
