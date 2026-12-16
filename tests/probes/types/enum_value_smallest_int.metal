// EXPECT: valid
// DISASM: OpConstant %int -2147483648
//
// INT_MIN is an enumerator's value however it is written, the next enumerator is INT_MIN + 1, and the enum stays
// an int. Apple: these values, sizeof 4.
enum One { A = ~2147483647 };
enum Two { X = 1 << 31, Y, Z = -2147483647 - 1 };
static_assert(A == -2147483647 - 1 && X == A && Z == X && Y == -2147483647, "the values");
static_assert(X < 0 && (X >> 31) == -1 && X + 1 == Y && sizeof(Two) == 4, "an int");
kernel void enum_value_smallest_int(device int *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Two e = Y;
    out[i] = X + (e == Y ? 0 : 1);
}
