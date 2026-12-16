// EXPECT: valid
// DISASM-MATCH: OpIAdd %int %[0-9]+ %int_1.*OpLoopMerge
// DISASM-NO-MATCH: OpLoopMerge.*OpIAdd %int %[0-9]+ %int_1
// The range is evaluated once, before the loop, as in C++: the "c++" in it is ahead of the loop and not in it.
// Apple gives 1231 for this loop on g = 0; evaluating the range on every iteration gives 1593.
kernel void range_for_range_evaluated_once(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int m[3][3] = { { 1, 2, 3 }, { 4, 5, 6 }, { 7, 8, 9 } };
    int c = int(g);
    int r = 0;
    for (int e : m[c++ % 3]) { r = r * 10 + e; }
    out[g] = r * 10 + c;
}
