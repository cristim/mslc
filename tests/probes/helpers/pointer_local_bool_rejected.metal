// EXPECT: error a bool pointer local ("p") is not lowered yet
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_bool_rejected(device bool* in [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    device bool* p = in + g;
    *p = true;
}
