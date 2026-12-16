// EXPECT: error a shift in a constant expression has a negative operand
//
// A negative int shifted left is undefined in C++14, so it is no constant expression. Apple: "static_assert
// expression is not an integral constant expression".
static_assert((-1 << 1) == -2, "");
kernel void constant_shift_left_of_negative_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
