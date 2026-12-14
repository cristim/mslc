// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// An aligned attribute on the struct of a typedef, before the name or after the body. Apple: alignof 16.
typedef struct { float a; } __attribute__((aligned(16))) T1;
typedef struct __attribute__((aligned(16))) Tag2 { float a; } T2;
struct O { char c; T1 s; T2 t; };
static_assert(alignof(T1) == 16 && sizeof(T1) == 16, "suffix");
static_assert(alignof(T2) == 16 && sizeof(T2) == 16, "prefix");
kernel void alignas_gnu_aligned_typedef(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].s.a + o[0].t.a;
}
