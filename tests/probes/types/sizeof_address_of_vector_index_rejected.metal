// EXPECT: error sizeof of this expression is not lowered
//
// An element of a matrix column is a component of a vector, which has no address. Apple: "address of vector element
// requested".
kernel void sizeof_address_of_vector_index_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float2x2 m = float2x2(1.0f);
    static_assert(sizeof(&m[0][0]) == 8, "component");
    out[i] = m[0][0];
}
