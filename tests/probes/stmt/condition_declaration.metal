// EXPECT: valid
// DISASM: OpLoopMerge
// DISASM: OpSwitch
// "T x = e" as the condition of an if, a while, a switch and a for declares x for the whole statement, the else
// branch included, and tests it. Apple accepts each of these; the values are compared with Apple's by execution in
// tests/diffcheck/kernel/condition_declarations.metal.
kernel void condition_declaration(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int n = int(out[i]);
    if (float x = out[i]) { out[i] = x; } else { out[i] = x + 2; }
    if (int x{3}) out[i] += x; else if (int y = x + 1) out[i] += x + y;
    if (const auto x = out[i]) { { float x = 1; out[i] += x; } }
    while (int x = n) { n--; if (x == 2) continue; if (x == 9) break; out[i] += x; }
    switch (int x = n % 4) { case 1: out[i] = x; break; default: out[i] = x + 1; }
    for (int k = 3; int x = k; k--) { if (x == 2) continue; out[i] += x; }
}
