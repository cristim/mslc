// EXPECT: error static assertion failed: t.b
//
// A wrong value is caught: the member t.b is 16 aligned, so asserting 4 fails. Apple refuses it too.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_member_static_assert_failed_rejected(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    T t;
    static_assert(alignof(t.b) == 4, "t.b");
    out[idx] = 1.0f;
}
