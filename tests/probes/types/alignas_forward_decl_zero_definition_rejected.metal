// EXPECT: error different alignment
//
// A definition whose alignas has no effect after a forward declaration that has one is refused. Apple:
// "redeclaration has different alignment requirement (1 vs 8)".
struct alignas(8) Fwd;
struct alignas(0) Fwd { float a; };
kernel void alignas_forward_decl_zero_definition_rejected(device float *out [[buffer(0)]], device Fwd *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].a;
}
