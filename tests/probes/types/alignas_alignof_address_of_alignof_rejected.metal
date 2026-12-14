// EXPECT: error cannot take the address of an rvalue
//
// The same for the result of alignof. Apple: "cannot take the address of an rvalue of type 'unsigned long'".
kernel void alignas_alignof_address_of_alignof_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(alignof(&alignof(float)) == 8, "alignof");
    out[i] = 1.0f;
}
