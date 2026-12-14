// EXPECT: error would wrap as an unsigned one
//
// sizeof(int) - 5 is unsigned and wraps to a huge value, so the assertion holds in Apple's compiler. mslc does not
// model the wrap and refuses the expression; read as an int it would be -1 and the assertion would fail instead.
static_assert(sizeof(int) - 5 > 0, "");
kernel void constant_sizeof_minus_wraps_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
