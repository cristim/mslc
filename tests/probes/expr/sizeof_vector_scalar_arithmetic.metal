// EXPECT: valid
//
// A vector beside a scalar is the vector, the scalar converting to its element, and a packed vector stays packed. A
// comparison with a vector is a bool vector of that width, packed (3 bytes, aligned to 1) when the arithmetic result
// would be. Every value was read from Apple.
kernel void sizeof_vector_scalar_arithmetic(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    char ch = 1;
    float3 v = float3(1.0f);
    int3 iv = int3(1);
    packed_float3 pk = packed_float3(1.0f);
    packed_float2 p2 = packed_float2(1.0f);
    static_assert(sizeof(v * 2) == 16 && sizeof(iv + ch) == 16 && sizeof(iv * 1l) == 16 && sizeof(v * 1.0h) == 16, "vector");
    static_assert(sizeof(half3(1.0h) * x) == 8 && sizeof(half3(1.0h) * 2) == 8, "half3");
    static_assert(sizeof(pk / 2) == 12 && alignof(pk * 2) == 4 && sizeof(2 * pk) == 12 && sizeof(p2 * 2) == 8, "packed");
    static_assert(sizeof(v < v) == 4 && sizeof(v < x) == 4 && sizeof(x < v) == 4 && sizeof(iv < 1) == 4, "compared");
    static_assert(sizeof(pk > 0) == 3 && alignof(pk > 0) == 1 && sizeof(pk > v) == 3 && sizeof(v > pk) == 4, "packed compared");
    out[i] = x + ch + v.x + iv.x + pk.x + p2.x;
}
