// EXPECT: error const
// A store through a pointer to const is refused.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_const_write_rejected(device float* in [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    device const float* p = in + gid;
    p[0] = 1.0f;
}
