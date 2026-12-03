// EXPECT: valid
// A constant pointer local, which can read and never write.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_constant(constant float* table [[buffer(0)]], device float* out [[buffer(1)]],
                                   uint gid [[thread_position_in_grid]])
{
    constant float* t = table + 2;
    out[gid] = t[0] + t[1] + *table;
}
