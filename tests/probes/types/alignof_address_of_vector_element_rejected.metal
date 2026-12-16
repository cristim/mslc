// EXPECT: error alignof of this expression is not lowered
//
// A component of a vector has no address. Apple: "address of vector element requested".
kernel void alignof_address_of_vector_element_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float4 v = float4(1.0f);
    static_assert(alignof(&v.x) == 8, "component");
    out[i] = v.x;
}
