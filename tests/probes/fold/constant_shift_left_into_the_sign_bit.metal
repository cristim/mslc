// EXPECT: valid
//
// C++14 [expr.shift]: an int shifted left whose result the unsigned type holds is converted to int, so 1 << 31
// is INT_MIN in a constant expression. Each assertion holds in Apple.
static_assert((1 << 31) == -2147483647 - 1, "1 << 31 is INT_MIN");
static_assert((3 << 30) == -1073741824, "3 << 30 wraps into the sign bit");
static_assert((1 << 31) < 0 && (1 << 31) + 1 == -2147483647, "INT_MIN takes part in arithmetic");
static_assert(~(1 << 31) == 2147483647 && (-2147483647 - 1) / 2 == -1073741824, "and in the other operators");
static_assert(7 % -1 == 0 && -7 / -1 == 7, "a divisor of -1 is fine away from INT_MIN");
constant int smallest = 1 << 31;
static_assert(smallest == -2147483647 - 1, "a named INT_MIN");
kernel void constant_shift_left_into_the_sign_bit(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(smallest);
}
