// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// GNU aligned on a forward declaration is inherited by the definition, which needs no attribute of its own.
// Apple: alignof 16.
struct __attribute__((aligned(16))) Fwd;
struct Fwd { float a; };
struct O { char c; Fwd f; };
static_assert(alignof(Fwd) == 16, "inherited");
kernel void alignas_forward_decl_gnu_inherited(device float *out [[buffer(0)]], device O *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].f.a;
}
