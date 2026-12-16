// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 20
// __attribute__((aligned(N))) on a typedef, before the type, after it or after the name. Every value is Apple's.
// The typedef has that alignment and keeps its size, so a member of it starts on a multiple of N and the next
// member follows it directly (S: f at 16, d at 20). A typedef of it inherits the alignment (g16) unless it has its
// own (g8). A variable's own aligned replaces it (lower), and a template argument drops it (W<f16>).
typedef float __attribute__((aligned(16))) f16;
typedef float s16 __attribute__((aligned(16)));
typedef __attribute__((aligned(16))) float p16;
typedef float __attribute__((aligned(8))) b32 __attribute__((aligned(32)));
typedef float __attribute__((aligned)) bare;
typedef f16 g16;
typedef f16 __attribute__((aligned(8))) g8;
struct T { float a; };
typedef T T16 __attribute__((aligned(16)));
struct S { char c; f16 f; char d; };
struct S2 { char c; T16 t; float x; };
struct S3 { f16 a; f16 b; };
struct S4 { f16 a[4]; char c; };
struct S5 { char c; f16 f __attribute__((aligned(8))); };
template <typename U> struct W { char c; U u; };
template <typename U = f16> struct WD { char c; U u; };
static_assert(alignof(f16) == 16 && sizeof(f16) == 4, "after the type");
static_assert(alignof(s16) == 16 && alignof(p16) == 16 && alignof(b32) == 32 && alignof(bare) == 16, "other positions");
static_assert(alignof(g16) == 16 && alignof(g8) == 8, "a typedef of a typedef");
static_assert(alignof(T16) == 16 && sizeof(T16) == 4, "a struct");
static_assert(sizeof(S) == 32 && alignof(S) == 16, "a member");
static_assert(sizeof(S2) == 32 && sizeof(S3) == 32 && sizeof(S4) == 32 && sizeof(S5) == 32, "members");
static_assert(sizeof(W<f16>) == 8 && alignof(W<f16>) == 4, "a template argument drops it");
static_assert(sizeof(WD<>) == 8 && alignof(WD<>) == 4, "a default template argument drops it");
static_assert(sizeof(f16[5]) == 32 && alignof(f16[5]) == 16 && sizeof(f16[2][3]) == 32, "an array is padded");
kernel void alignas_gnu_typedef(device float *out [[buffer(0)]], device S *ps [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    f16 x = 1;
    f16 lower __attribute__((aligned(8))) = 2;
    alignas(32) f16 raised = 3;
    f16 a[5] = { 1, 2, 3, 4, 5 };
    static_assert(alignof(x) == 16 && sizeof(x) == 4, "a local");
    static_assert(alignof(lower) == 8 && alignof(raised) == 32, "with the variable's own");
    static_assert(sizeof(a) == 32 && alignof(a) == 16, "a local array");
    out[i] = x + lower + raised + a[4] + ps[i].f + float(ps[i].d);
}
