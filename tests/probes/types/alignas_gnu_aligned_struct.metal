// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// __attribute__((aligned(16))) after "struct" aligns the struct as alignas(16) does. Apple: alignof 16, sizeof 16.
struct __attribute__((aligned(16))) S { float a; };
struct O { char c; S s; };
static_assert(alignof(S) == 16, "align");
static_assert(sizeof(S) == 16, "size");
static_assert(sizeof(O) == 32, "outer size");
kernel void alignas_gnu_aligned_struct(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].s.a;
}
