// EXPECT: error count outside 0 to 63
//
// Apple: "static_assert expression is not an integral constant expression".
static_assert((1L >> 64) == 0, "");
kernel void constant_long_shift_count_is_the_width_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
