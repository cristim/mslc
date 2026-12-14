// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
// __attribute__((aligned(N))) on an enum, after the keyword or after the closing brace, and on a typedef of one.
// Every value is Apple's: the enum has that alignment and keeps its size, so a member of it starts on a multiple
// of N. alignas is refused there (alignas_enum_rejected).
enum __attribute__((aligned(16))) E { A, B };
enum F { C } __attribute__((aligned(16)));
enum class __attribute__((aligned(16))) G : int { X };
enum __attribute__((aligned(8))) H { D } __attribute__((aligned(32)));
typedef enum { K } TE __attribute__((aligned(16)));
typedef enum __attribute__((aligned(16))) { L } TF;
enum __attribute__((frobnicate)) U { M };
struct S { char c; E e; };
static_assert(alignof(E) == 16 && sizeof(E) == 4, "after the keyword");
static_assert(alignof(F) == 16 && sizeof(F) == 4, "after the closing brace");
static_assert(alignof(G) == 16 && sizeof(G) == 4, "a scoped enum");
static_assert(alignof(H) == 32, "both");
static_assert(alignof(TE) == 16 && alignof(TF) == 16 && sizeof(TE) == 4, "a typedef of an enum");
static_assert(alignof(U) == 4, "an unknown attribute is ignored");
static_assert(sizeof(S) == 32 && alignof(S) == 16, "a member");
kernel void alignas_gnu_enum(device float *out [[buffer(0)]], device S *ps [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    E e = B;
    static_assert(alignof(e) == 16, "a local");
    out[i] = float(e) + float(ps[i].e) + float(C) + float(D) + float(K) + float(L) + float(M);
}
