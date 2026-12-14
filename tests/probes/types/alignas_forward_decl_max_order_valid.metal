// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// Several alignas on one declaration are its greatest, in any order: 8 and 16 on the forward declaration,
// 16 and 8 on the definition. Apple accepts it, alignof 16.
struct alignas(8) alignas(16) Fwd;
struct alignas(16) alignas(8) Fwd { float a; };
struct O { char c; Fwd f; };
static_assert(alignof(Fwd) == 16, "align");
kernel void alignas_forward_decl_max_order_valid(device float *out [[buffer(0)]], device O *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].f.a;
}
