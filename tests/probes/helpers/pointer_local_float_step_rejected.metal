// EXPECT: error pointer arithmetic takes an integer
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_float_step_rejected(device float* b [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    device float* p = b;
    p += 1.5f;
    p[0] = 1.0f;
}
