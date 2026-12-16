// EXPECT: valid
//
// A negative int shifted right is an arithmetic shift in a constant expression. Each value is Apple's.
static_assert(((1 << 31) >> 31) == -1 && ((1 << 31) >> 1) == -1073741824, "INT_MIN");
static_assert((-5 >> 1) == -3 && (-8 >> 1) == -4 && (-1 >> 31) == -1 && (-1 >> 0) == -1, "rounds down");
constant int smallest = 1 << 31;
constant int halved = smallest >> 1;
static_assert(halved == -1073741824 && (halved >> 29) == -2, "through named constants");
kernel void constant_shift_right_of_negative(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[(smallest >> 31) + 3];
    static_assert(sizeof(a) == 8, "as an array length");
    a[1] = float(halved >> 29);
    out[i] = a[1];
}
