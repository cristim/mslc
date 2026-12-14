// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
// Apple: "unknown attribute 'frobnicate' ignored" (a warning) in each position, and an empty list is accepted.
// An unknown name next to aligned leaves aligned its effect: sizeof(C) is 32 in Apple.
struct __attribute__((frobnicate)) A { float a; };
struct B { float a __attribute__((frobnicate("x", (1 + 2)))); } __attribute__((__frobnicate__(1, 2)));
struct C { char c; float a __attribute__((frobnicate, aligned(16))); };
struct __attribute__(()) D { float a; };
static_assert(sizeof(A) == 4 && sizeof(B) == 4 && sizeof(D) == 4, "ignored");
static_assert(sizeof(C) == 32 && alignof(C) == 16, "aligned next to an unknown name");
kernel void alignas_gnu_unknown_attribute_ignored(device float *out [[buffer(0)]], device C *pc [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    A a = { 1 };
    B b = { 2 };
    D d = { 3 };
    out[i] = a.a + b.a + d.a + pc[i].a;
}
