// EXPECT: valid
// DISASM: OpSwitch
// "if (init; condition)" and "switch (init; selector)", C++17. Apple accepts them in every language version, with
// the warning "'if' initialization statements are a C++17 extension". The init-statement may be a declaration of
// several names, an expression or empty, and the condition after it may itself be a declaration.
kernel void condition_init_statement(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int z;
    if (int x = 3; x > 2) { out[i] = x; } else { out[i] = -x; }
    if (int x = 3, y = 4; x < y) { out[i] += x + y; }
    if (z = 3; z > 2) { out[i] += z; }
    if (; out[i] > 2) { out[i] += 1; }
    if (int x = 3; int y = x + 1) { out[i] += x + y; }
    switch (int x = 3; x) { case 3: out[i] += x; break; default: break; }
}
