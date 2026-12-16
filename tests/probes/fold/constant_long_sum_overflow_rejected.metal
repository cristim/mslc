// EXPECT: error an integer constant expression overflows its type
//
// Apple: "static_assert expression is not an integral constant expression".
static_assert(9223372036854775807L + 1 < 0, "");
kernel void constant_long_sum_overflow_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
