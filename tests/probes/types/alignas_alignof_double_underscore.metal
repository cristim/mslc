// EXPECT: valid
//
// __alignof and __alignof__ spell alignof. Apple agrees.
struct T { float a; alignas(16) float b; float4 c; };
struct I { alignas(16) float b; };
struct U { I i; float4 q; };
kernel void alignas_alignof_double_underscore(device float *out [[buffer(0)]], device T *o [[buffer(1)]], uint idx [[thread_position_in_grid]])
{
    alignas(16) auto a = 1.0f;
    static_assert(__alignof(a) == 16, "__alignof");
    static_assert(__alignof__(a) == 16, "__alignof__");
    static_assert(__alignof(float4) == 16, "type");
    out[idx] = 1.0f;
}
