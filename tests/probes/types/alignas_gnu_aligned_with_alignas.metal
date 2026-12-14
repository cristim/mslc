// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 32
//
// aligned and alignas on one struct combine by the largest, in either order. Apple: A=32, A=16, A=32.
struct __attribute__((aligned(16))) alignas(32) A { float a; };
struct __attribute__((aligned(16))) alignas(8) B { float a; };
struct alignas(32) __attribute__((aligned(16))) C { float a; };
struct O { char c; A a; };
static_assert(alignof(A) == 32, "alignas wins");
static_assert(alignof(B) == 16, "aligned wins");
static_assert(alignof(C) == 32, "order is free");
kernel void alignas_gnu_aligned_with_alignas(device float *out [[buffer(0)]], device O *o [[buffer(1)]], device B *b [[buffer(2)]], device C *c [[buffer(3)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].a.a + b[0].a + c[0].a;
}
