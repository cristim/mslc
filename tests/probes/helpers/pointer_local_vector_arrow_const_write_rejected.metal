// EXPECT: error const
// A component written through p-> on a pointer to const vector is refused, as p[0].x = is.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_vector_arrow_const_write_rejected(device const float4* in [[buffer(0)]],
                                                            uint gid [[thread_position_in_grid]])
{
    device const float4* p = in + gid;
    p->x = 1.0f;
}
