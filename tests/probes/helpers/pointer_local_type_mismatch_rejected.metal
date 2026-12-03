// EXPECT: error not the same element type
// A pointer local takes only a pointer to its own element type.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_type_mismatch_rejected(device uint* in [[buffer(0)]], device float* out [[buffer(1)]],
                                                 uint gid [[thread_position_in_grid]])
{
    device float* p = in + gid;
    out[gid] = *p;
}
