// EXPECT: error a bool pointer local ("p") is not lowered yet
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_bool2_rejected(device bool2* b [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    device bool2* p = b + g;
    p[0] = bool2(true, false);
}
