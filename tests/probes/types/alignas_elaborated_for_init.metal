// EXPECT: valid
// DISASM: OpLoopMerge
//
// An elaborated struct type, with alignas, in a for initialiser. Apple accepts it.
struct S { float a; };
kernel void alignas_elaborated_for_init(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float acc = 0.0;
    for (alignas(16) struct S s = S{ 1.0 }; s.a < 4.0; s.a += 1.0) acc += s.a;
    out[i] = acc;
}
