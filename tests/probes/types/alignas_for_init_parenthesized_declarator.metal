// EXPECT: valid
// DISASM: OpLoopMerge
//
// alignas and a parenthesised declarator with an initialiser in a for initialiser. Apple: alignof(a) 16.
kernel void alignas_for_init_parenthesized_declarator(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float acc = 0.0f;
    for (alignas(16) float(a) = 0.0f; a < 4.0f; a += 1.0f) acc += a;
    out[i] = acc;
}
