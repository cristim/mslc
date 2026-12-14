// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// The same for a class template: declared with alignas, defined with it. Apple: alignof(Tp<float>) is 16.
template <typename T> struct alignas(16) Tp;
template <typename T> struct alignas(16) Tp { T a; };
struct O { char c; Tp<float> t; };
static_assert(alignof(Tp<float>) == 16, "align");
kernel void alignas_forward_decl_template_valid(device float *out [[buffer(0)]], device O *p [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = p[0].t.a;
}
