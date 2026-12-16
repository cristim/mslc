// EXPECT: error an integer constant expression overflows its type
//
// As constant_smallest_long_over_minus_one_rejected, for the remainder.
static_assert((1L << 63) % -1 == 0, "");
kernel void constant_smallest_long_modulo_minus_one_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
