// EXPECT: error an integer constant expression overflows an int
//
// (1L << 62) << 2 needs 65 bits. Apple: "static_assert expression is not an integral constant expression".
static_assert(((1L << 62) << 2) == 0, "");
kernel void constant_long_shift_left_past_the_sign_bit_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
