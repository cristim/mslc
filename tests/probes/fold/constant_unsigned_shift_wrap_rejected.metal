// EXPECT: error an integer constant expression overflows its type
//
// 1u << 31 << 1 wraps to 0 in Apple's compiler; refused here, as every unsigned wrap is.
static_assert((1u << 31 << 1) == 0, "");
kernel void constant_unsigned_shift_wrap_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
