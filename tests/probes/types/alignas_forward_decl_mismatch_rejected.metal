// EXPECT: error different alignment
//
// Two forward declarations that ask for different alignments are refused. Apple: "redeclaration has different
// alignment requirement (8 vs 16)".
struct alignas(16) Fwd;
struct alignas(8) Fwd;
struct alignas(16) Fwd { float a; };
kernel void alignas_forward_decl_mismatch_rejected(device float *out [[buffer(0)]], device Fwd *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].a;
}
