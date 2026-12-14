// EXPECT: error static assertion failed: wrong size
//
// A false static_assert over sizeof of an expression is refused with its message, not silently passed. Apple
// refuses it with "static assertion failed".
kernel void static_assert_sizeof_expression_failed_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto a = 1.0f;
    static_assert(sizeof(a) == 8, "wrong size");
    out[i] = a;
}
