// EXPECT: error an integer constant expression overflows an int
//
// -INT_MIN overflows. Apple: "static_assert expression is not an integral constant expression".
static_assert(-(1 << 31) != 0, "");
kernel void constant_smallest_int_negated_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
