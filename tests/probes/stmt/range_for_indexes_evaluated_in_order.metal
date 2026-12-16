// EXPECT: valid
// DISASM-MATCH: OpBitwiseAnd.*OpSRem
// DISASM-NO-MATCH: OpSRem.*OpBitwiseAnd
// The indexes of a range are evaluated once and from left to right, as in Apple: "c++ & 1" is ahead of "c++ % 3".
kernel void range_for_indexes_evaluated_in_order(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int m[2][3][2] = { { { 1, 2 }, { 3, 4 }, { 5, 6 } }, { { 7, 8 }, { 9, 10 }, { 11, 12 } } };
    int c = int(g);
    for (int e : m[c++ & 1][c++ % 3]) { out[g] = out[g] * 16 + e; }
}
