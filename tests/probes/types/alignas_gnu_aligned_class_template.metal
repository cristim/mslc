// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// aligned on a class template is read when an instance is made. Apple: alignof 16.
template <class X> struct __attribute__((aligned(16))) T { X v; };
struct O { char c; T<float> t; };
static_assert(alignof(T<float>) == 16 && sizeof(T<float>) == 16, "instance");
kernel void alignas_gnu_aligned_class_template(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].t.v;
}
