// EXPECT: error a local of type float* is not lowered yet, since a pointer is not a value mslc can declare in a function's own storage
// A thread pointer local into a local array is refused, not miscompiled: its
// base has to be one array known at compile time, and the offset moves.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_thread_rejected(device float* out [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    float local[8];
    for (uint i = 0; i < 8; ++i) { local[i] = float(i); }
    thread float* pick = gid > 1 ? &local[1] : &local[5];
    out[gid] = pick[1];
}
