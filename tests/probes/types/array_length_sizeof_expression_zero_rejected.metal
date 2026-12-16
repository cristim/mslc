// EXPECT: error zero-length arrays are not permitted in C++
//
// A length that folds to zero when the local is lowered is refused there. Apple: "zero-length arrays are not
// permitted in C++".
kernel void array_length_sizeof_expression_zero_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    float a[sizeof(x) - 4];
    out[i] = x;
}
