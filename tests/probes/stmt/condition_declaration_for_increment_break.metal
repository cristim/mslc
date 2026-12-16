// EXPECT: valid
// DISASM-CAPTURE: OpStore (%[0-9]+) %true[^%]*OpStore (%[0-9]+) %true
// DISASM-MATCH-CAPTURED: OpStore $2 %false[^%]*OpStore $1 %false
// DISASM-MATCH-CAPTURED: OpLoad %bool $1[^0-9%][^%]*OpSelectionMerge
// The increment names the variable of the condition, so it runs in the body after a loop of one iteration. That
// loop's own step clears both of its flags ($2 ends it, $1 says the body did not break), and the first flag is
// tested after it: a break in the body leaves it set and the outer loop is left without the increment.
kernel void condition_declaration_for_increment_break(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int n = int(g);
    for (int i = 1; int x = 9 - i; i += x) { if (n == 3) break; }
    out[g] = n;
}
