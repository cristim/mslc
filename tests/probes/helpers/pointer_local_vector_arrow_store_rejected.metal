// EXPECT: error assigning to the component "y" through "v->" is not lowered yet; write v[0].y
kernel void pointer_local_vector_arrow_store_rejected(device int3* in [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    device int3* v = in + i;
    v->y = 4;
}
