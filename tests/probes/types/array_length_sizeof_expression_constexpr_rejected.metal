// EXPECT: error the length of the constexpr, static or threadgroup array "a" is the size of an expression
//
// A constexpr array is folded by the parser, which does not know the size of an expression. Apple accepts it (16
// bytes); mslc is deliberately stricter and says so.
kernel void array_length_sizeof_expression_constexpr_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto x = 1.0f;
    constexpr float a[sizeof(x)] = {1.0f, 2.0f, 3.0f, 4.0f};
    out[i] = a[0] + x;
}
