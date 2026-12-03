// EXPECT: valid
// p->x on a pointer to a vector is a component of *p.
kernel void pointer_local_vector_arrow(device const float3* in [[buffer(0)]], device float* out [[buffer(1)]],
                                       uint i [[thread_position_in_grid]])
{
    device const float3* p = in + i;
    out[i] = p->x + (p + 1)->z;
}
