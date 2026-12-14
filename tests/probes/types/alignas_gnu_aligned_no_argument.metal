// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// aligned without an argument is 16, the largest alignment of a Metal type. Apple: alignof 16, sizeof 16.
struct __attribute__((aligned)) S { float a; };
struct O { char c; S s; };
static_assert(alignof(S) == 16 && sizeof(S) == 16, "default");
kernel void alignas_gnu_aligned_no_argument(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].s.a;
}
