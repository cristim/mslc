// EXPECT: error an integer constant expression overflows an int
//
// 3 << 31 needs 33 bits, so it is no constant expression. Apple: "static_assert expression is not an integral
// constant expression".
static_assert((3 << 31) != 0, "");
kernel void constant_shift_left_past_the_sign_bit_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
