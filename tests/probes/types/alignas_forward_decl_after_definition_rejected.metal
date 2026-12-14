// EXPECT: error must be specified on definition
//
// An alignas forward declaration after a definition that has none is refused. Apple refuses it with the same words.
struct Fwd { float a; };
struct alignas(16) Fwd;
kernel void alignas_forward_decl_after_definition_rejected(device float *out [[buffer(0)]], device Fwd *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].a;
}
