// EXPECT: error an integer constant expression overflows an int
//
// INT_MIN % -1 is undefined, as INT_MIN / -1 is. Apple: "static_assert expression is not an integral constant
// expression".
static_assert((-2147483647 - 1) % -1 == 0, "");
kernel void constant_smallest_int_modulo_minus_one_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
