// EXPECT: valid
// DISASM-CAPTURE: OpLoopMerge (%[0-9]+) %[0-9]+ None
// DISASM-MATCH-CAPTURED: OpBranch $1[^0-9]
// "while (int x = n)" leaves the loop when x is zero: the test of x branches to the loop's merge block. Without that
// branch the module would still be valid and the loop would never end.
kernel void condition_declaration_while_leaves_the_loop(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int n = int(g);
    while (int x = n) { n -= 1; out[g] += x; }
}
