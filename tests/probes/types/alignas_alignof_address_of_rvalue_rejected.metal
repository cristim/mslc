// EXPECT: error cannot take the address of an rvalue
//
// alignof(&1) takes the address of a literal. Apple: "cannot take the address of an rvalue of type 'int'".
kernel void alignas_alignof_address_of_rvalue_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(alignof(&1) == 8, "literal");
    out[i] = 1.0f;
}
