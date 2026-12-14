// EXPECT: error overflows an int
//
// 1 << 31 overflows an int in mslc's constant folder; Apple folds it to INT_MIN and then ignores the alignas.
// A residual: write 2147483648u instead.
struct alignas(1 << 31) S { float a; };
kernel void alignas_folded_shift_overflow_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0;
}
