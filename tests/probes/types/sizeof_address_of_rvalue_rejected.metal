// EXPECT: error cannot take the address of an rvalue in sizeof
//
// sizeof(&(x + 1)) takes the address of a value. Apple: "cannot take the address of an rvalue of type 'float'".
kernel void sizeof_address_of_rvalue_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(&(x + 1)) == 8, "value");
    out[i] = x;
}
