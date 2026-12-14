// EXPECT: error is not an expression of an integer type
//
// The conditional is a float whichever arm folds, and a float is no array length. Apple: "conversion from 'float'
// to 'unsigned long' is not allowed in a converted constant expression".
kernel void array_length_sizeof_expression_float_type_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    float a[true ? sizeof(x) : 2.5f];
    out[i] = x;
}
