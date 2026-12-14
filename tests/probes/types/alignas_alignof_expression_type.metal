// EXPECT: valid
//
// alignof of arithmetic, a literal and a pointer parameter is the type's: 4, 4, 2 and 8. Apple agrees.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_expression_type(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    alignas(16) auto a = 1.0f;
    static_assert(alignof(a + 1) == 4, "arithmetic");
    static_assert(alignof(1) == 4, "int literal");
    static_assert(alignof(1.0h) == 2, "half literal");
    static_assert(alignof(o) == 8, "device pointer");
    out[idx] = 1.0f;
}
