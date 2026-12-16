// EXPECT: error an integer constant expression overflows its type
//
// A long product that overflows is no constant expression. Apple: "static_assert expression is not an integral
// constant expression".
static_assert((1L << 62) * 4 == 0, "");
kernel void constant_long_overflow_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
