// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// The attribute after the closing brace is read like the one after "struct". Apple: alignof 16, sizeof 16.
struct S { float a; } __attribute__((aligned(16)));
struct O { char c; S s; };
static_assert(alignof(S) == 16, "align");
static_assert(sizeof(S) == 16, "size");
kernel void alignas_gnu_aligned_suffix(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].s.a;
}
