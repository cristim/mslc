// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// GNU aligned on a forward declaration of a class template is inherited by the definition, also when the
// definition has an alignas of its own. Apple: alignof(P<float>) 16, sizeof(O) 32.
template <typename X> struct __attribute__((aligned(16))) P;
template <typename X> struct P { X a; };
template <typename X> struct __attribute__((aligned(16))) Q;
template <typename X> struct alignas(8) Q { X a; };
struct O { char c; P<float> p; };
static_assert(alignof(P<float>) == 16 && sizeof(O) == 32, "plain definition");
static_assert(alignof(Q<float>) == 16, "definition with alignas");
kernel void alignas_forward_decl_template_gnu_inherited(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].p.a;
}
