// EXPECT: error not a supported constant expression
//
// A length that reads a variable is no constant. Apple: "array size is not a constant expression" (it then treats the
// array as a variable length one and refuses that).
kernel void array_length_sizeof_expression_runtime_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    float a[sizeof(x) + i];
    out[i] = x;
}
