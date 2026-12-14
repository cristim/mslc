// EXPECT: error must be specified on definition
//
// An alignas on a forward declaration has to be on the definition too. Apple refuses it with the same words.
struct alignas(16) Fwd;
struct Fwd { float a; };
kernel void alignas_forward_decl_def_without_alignas_rejected(device float *out [[buffer(0)]], device Fwd *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].a;
}
