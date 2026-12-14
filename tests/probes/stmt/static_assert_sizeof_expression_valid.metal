// EXPECT: valid
//
// A statement static_assert over sizeof of an expression, whose type is only known once the local is lowered, is
// checked then. Apple accepts it.
kernel void static_assert_sizeof_expression_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto a = 1.0f;
    auto v = float4(1.0f);
    static_assert(sizeof(a) == 4, "float");
    static_assert(sizeof(v) == 16 && sizeof(v.x) == 4, "float4");
    out[i] = a + v.y;
}
