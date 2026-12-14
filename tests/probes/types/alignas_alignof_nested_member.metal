// EXPECT: valid
//
// alignof through a nested member: u.i is a struct whose field is 16 aligned, u.i.b is 16, and a swizzle
// of a float4 member is a float. Apple agrees.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_nested_member(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    U u;
    static_assert(alignof(u.i) == 16, "u.i");
    static_assert(alignof(u.i.b) == 16, "u.i.b");
    static_assert(alignof(u.q.x) == 4, "u.q.x");
    out[idx] = 1.0f;
}
