// EXPECT: valid
//
// alignof of a member names the member's own alignas: t.a 4, t.b 16, t.c 16, and the same through a
// parenthesis, ->, an index and a dereference (struct T is 16). Apple agrees.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_member(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    T t;
    device T *p = o;
    static_assert(alignof(t.a) == 4, "t.a");
    static_assert(alignof(t.b) == 16, "t.b");
    static_assert(alignof(t.c) == 16, "t.c");
    static_assert(alignof((t).b) == 16, "(t).b");
    static_assert(alignof(p->b) == 16, "p->b");
    static_assert(alignof(p[0].b) == 16, "p[0].b");
    static_assert(alignof(*p) == 16, "*p");
    out[idx] = 1.0f;
}
