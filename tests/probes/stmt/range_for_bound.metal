// EXPECT: valid
// DISASM: OpULessThan
// DISASM-NOT: OpULessThanEqual
// DISASM-MATCH: OpULessThan %bool %[0-9]+ %uint_3
// A range-based for over an array of three runs while its index is below three.
kernel void range_for_bound(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int a[3] = { 1, 2, int(g) };
    for (int e : a) { out[g] += e; }
}
