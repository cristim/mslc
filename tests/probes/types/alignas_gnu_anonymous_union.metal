// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 32
// __attribute__((aligned(N))) before or after the body of an anonymous union, or of an anonymous struct inside
// one, raises its alignment and pads its size, as alignas does. Sizes and alignments are Apple's. Below the natural
// alignment it has no effect (E), and it combines with alignas by taking the largest (D).
struct A { char c; union __attribute__((aligned(16))) { float f; int i; }; char d; };
struct B { char c; union { float f; int i; } __attribute__((aligned(16))); char d; };
struct C { char c; union { struct { float a; int b; } __attribute__((aligned(16))); float f; }; char d; };
struct D { char c; union alignas(8) __attribute__((aligned(32))) { float f; int i; }; char d; };
struct E { char c; union __attribute__((aligned(1))) { float f; int i; }; char d; };
struct F { char c; union __attribute__((aligned(8))) { float f; int i; } __attribute__((aligned(32))); char d; };
struct G { char c; union { struct __attribute__((aligned(16))) { float a; int b; }; float f; }; char d; };
static_assert(sizeof(A) == 48 && alignof(A) == 16, "before the body");
static_assert(sizeof(B) == 48 && alignof(B) == 16, "after the body");
static_assert(sizeof(C) == 48 && alignof(C) == 16, "struct in a union, after");
static_assert(sizeof(D) == 96 && alignof(D) == 32, "with alignas");
static_assert(sizeof(E) == 12 && alignof(E) == 4, "below the natural alignment");
static_assert(sizeof(F) == 96 && alignof(F) == 32, "before and after");
static_assert(sizeof(G) == 48 && alignof(G) == 16, "struct in a union, before");
kernel void alignas_gnu_anonymous_union(device float *out [[buffer(0)]], device A *pa [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = pa[i].f + float(pa[i].d);
}
