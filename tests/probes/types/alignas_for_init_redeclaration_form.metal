// EXPECT: valid
// DISASM: OpLoopMerge
//
// The spelling the known-issues entry gave: "for (alignas(16) float(a);;)", with no initialiser. Apple accepts it.
kernel void alignas_for_init_redeclaration_form(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float acc = 0.0f;
    for (alignas(16) float(a); ; ) {
        a = 2.0f;
        acc = a;
        if (acc > 1.0f) break;
    }
    out[i] = acc;
}
