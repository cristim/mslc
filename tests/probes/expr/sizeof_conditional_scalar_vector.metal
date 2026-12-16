// EXPECT: valid
//
// A conditional of a scalar and a vector is the vector, whichever arm it is, packed if the vector is: the scalar
// converts to its element type. Every value was read from Apple.
kernel void sizeof_conditional_scalar_vector(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    half h = 1.0h;
    char ch = 1;
    float4 v = float4(1.0f);
    int4 iv = int4(1);
    packed_float3 pk = packed_float3(1.0f);
    static_assert(sizeof(c ? x : v) == 16 && alignof(c ? x : v) == 16 && sizeof(c ? v : x) == 16, "float and float4");
    static_assert(sizeof(c ? 1 : v) == 16 && sizeof(c ? ch : v) == 16 && sizeof(c ? h : v) == 16, "converted to float");
    static_assert(sizeof(c ? x : half4(1.0h)) == 8 && sizeof(c ? 1 : half4(1.0h)) == 8, "half4");
    static_assert(sizeof(c ? ch : iv) == 16 && sizeof(c ? 1l : iv) == 16 && sizeof(c ? c : iv) == 16, "int4");
    static_assert(sizeof(c ? 300 : uchar4(1)) == 4 && sizeof(c ? 1 : bool4(true)) == 4, "narrow elements");
    static_assert(sizeof(c ? x : pk) == 12 && sizeof(c ? pk : x) == 12 && alignof(c ? pk : x) == 4, "packed");
    out[i] = x + h + ch + v.x + iv.x + pk.x;
}
