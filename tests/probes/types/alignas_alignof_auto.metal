// EXPECT: valid
//
// alignof of an auto local reads the alignas it was declared with, and the deduced type's
// alignment otherwise. Apple: 16, 4, 16.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_auto(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    alignas(16) auto a = 1.0f;
    auto b = 1.0f;
    auto c = float4(1);
    static_assert(alignof(a) == 16, "alignas auto");
    static_assert(alignof(b) == 4, "plain auto float");
    static_assert(alignof(c) == 16, "auto float4");
    out[idx] = 1.0f;
}
