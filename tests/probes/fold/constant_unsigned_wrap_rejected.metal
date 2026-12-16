// EXPECT: error an integer constant expression overflows its type
//
// 65536u * 65536u wraps to 0 in Apple's compiler. mslc does not model unsigned wrapping, so it refuses the
// expression rather than hold 4294967296 in a uint.
static_assert(65536u * 65536u == 0, "");
kernel void constant_unsigned_wrap_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
