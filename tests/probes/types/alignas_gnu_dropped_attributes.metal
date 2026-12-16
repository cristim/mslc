// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
// The attributes mslc drops: Apple accepts each of them in these positions with no effect on the layout (some with a
// warning, as for used and noreturn on a struct), and an empty list or an empty entry between commas as well.
// aligned next to them keeps its effect: sizeof(C) is 32 in Apple.
struct __attribute__((unused, used)) A { float a; };
struct B { float a __attribute__((deprecated("old"), visibility("default"))); } __attribute__((__unused__, deprecated));
struct C { char c; float a __attribute__((unused, , aligned(16))); };
struct __attribute__(()) D { float a __attribute__((, const, noreturn, unused())); };
static_assert(sizeof(A) == 4 && sizeof(B) == 4 && sizeof(D) == 4, "dropped");
static_assert(sizeof(C) == 32 && alignof(C) == 16, "aligned next to a dropped name");
kernel void alignas_gnu_dropped_attributes(device float *out [[buffer(0)]], device C *pc [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    A a = { 1 };
    D d = { 3 };
    float u __attribute__((unused)) = 4;
    out[i] = a.a + d.a + u + pc[i].a;
}
