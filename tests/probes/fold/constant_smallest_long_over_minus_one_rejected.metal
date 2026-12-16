// EXPECT: error an integer constant expression overflows its type
//
// The smallest long over -1 overflows, and would trap on the host if it were divided. Apple: "static_assert
// expression is not an integral constant expression".
static_assert((1L << 63) / -1 != 0, "");
kernel void constant_smallest_long_over_minus_one_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
