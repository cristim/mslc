// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 3 Offset 16
// A struct member whose declarator is in parentheses, "float(a);": alone, with an array length, nested, in a list
// and under alignas. Apple accepts each; the sizes are Apple's.
struct S { float(a); float (b)[2]; float((c)); float(d), (e); };
struct T { char c; alignas(16) float(a); };
static_assert(sizeof(S) == 24, "members");
static_assert(sizeof(T) == 32 && alignof(T) == 16, "under alignas");
kernel void parenthesized_declarator_field(device float *out [[buffer(0)]], device S *ps [[buffer(1)]], device T *pt [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = ps[i].a + ps[i].b[1] + ps[i].c + ps[i].d + ps[i].e + pt[i].a;
}
