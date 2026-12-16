// EXPECT: error redefinition of "x" in the same scope
//
// Apple: "redefinition of 'x'".
kernel void condition_declaration_while_redefined_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int n = 3;
    while (int x = n) { int x = 1; n -= x; }
    out[i] = n;
}
