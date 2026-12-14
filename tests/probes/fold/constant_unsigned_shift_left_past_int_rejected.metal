// EXPECT: error an integer constant expression overflows an int
//
// 1u << 31 is the unsigned 2147483648, not INT_MIN. mslc's folder holds no value above INT_MAX, so it refuses
// rather than wrap it into the sign bit; Apple accepts this source.
static_assert((1u << 31) > 0, "");
kernel void constant_unsigned_shift_left_past_int_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
