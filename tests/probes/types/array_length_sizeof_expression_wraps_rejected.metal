// EXPECT: error needs a constant integer between 1 and 4294967295
//
// sizeof is unsigned, so 4 - 8 wraps to a huge length. Apple: "array is too large (18446744073709551612 elements)".
kernel void array_length_sizeof_expression_wraps_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    float a[sizeof(x) - 8];
    out[i] = x;
}
