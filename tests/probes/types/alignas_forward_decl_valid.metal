// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// A forward declaration with alignas, then the definition repeating it. Apple: alignof 16.
struct alignas(16) Fwd;
struct alignas(16) Fwd { float a; };
struct O { char c; Fwd f; };
static_assert(alignof(Fwd) == 16 && sizeof(Fwd) == 16, "align");
kernel void alignas_forward_decl_valid(device float *out [[buffer(0)]], device O *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].f.a;
}
