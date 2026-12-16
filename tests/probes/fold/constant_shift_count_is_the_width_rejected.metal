// EXPECT: error count outside 0 to 31
//
// An int shifted by 32 is no constant expression, though a long may be shifted by up to 63. Apple refuses it.
static_assert(((1L << 32) >> 32) == 1, "a long takes it");
static_assert((1 >> 32) == 0, "");
kernel void constant_shift_count_is_the_width_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
