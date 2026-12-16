// EXPECT: error excess elements in array initializer
//
// The folded length bounds the initialiser list: sizeof of an auto char is 1. Apple: "excess elements in array
// initializer".
kernel void array_length_sizeof_expression_excess_elements_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto c = (char)1;
    float a[sizeof(c)] = {1.0f, 2.0f};
    out[i] = a[0] + c;
}
