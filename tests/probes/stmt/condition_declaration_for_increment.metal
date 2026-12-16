// EXPECT: valid
// DISASM: OpLoopMerge
// The increment of a for names the variable its condition declares, which is in scope there. Apple accepts it; the
// values, with continue and break in the body, are compared with Apple's in
// tests/diffcheck/kernel/condition_declarations.metal.
kernel void condition_declaration_for_increment(device int *out [[buffer(0)]], uint g [[thread_position_in_grid]])
{
    int n = int(g);
    for (int i = 1; int x = (i * (n + 2)) % 11; i += x) { if (i > 40) break; if (x == 5) continue; out[g] += x; }
}
