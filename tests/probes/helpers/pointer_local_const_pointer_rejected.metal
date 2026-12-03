// EXPECT: error cannot assign to the pointer "p", which is const
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_const_pointer_rejected(device float* b [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    device float* const p = b;
    p += 1;
    p[0] = 1.0f;
}
