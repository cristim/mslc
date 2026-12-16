// EXPECT: error an array whose first length is deduced has a length that is the size of an expression
//
// The first length is counted from the braced rows by the parser, which needs the inner lengths. Apple accepts it (8
// bytes); mslc is deliberately stricter and says so.
kernel void array_length_sizeof_expression_deduced_outer_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto c = (char)1;
    float a[][sizeof(c)] = {{1.0f}, {2.0f}};
    out[i] = a[1][0] + c;
}
