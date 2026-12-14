// EXPECT: valid
//
// An auto initialised with arithmetic or a comparison of a packed vector and a scalar is packed, and an array length
// written with its size follows. Apple gives 12, 4, 3, 3 and 4 for these, so the arrays are 48, 16, 12, 12 and 16
// bytes.
kernel void auto_packed_vector_arithmetic(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_float3 pk = packed_float3(1.0f, 2.0f, 3.0f);
    packed_uchar3 pu = packed_uchar3(1);
    packed_float2 p2 = packed_float2(1.0f);
    auto halved = pk / 2;
    auto doubled = pk * 2;
    auto positive = pk > 0;
    auto bytes = pu * 2;
    auto pair = p2 * 2;
    float a[sizeof(halved)], b[alignof(doubled)], c[sizeof(positive)], d[sizeof(bytes)], e[alignof(pair)];
    static_assert(sizeof(halved) == 12 && alignof(doubled) == 4 && sizeof(positive) == 3, "float3");
    static_assert(sizeof(bytes) == 3 && alignof(pair) == 4, "uchar3, float2");
    static_assert(sizeof(a) == 48 && sizeof(b) == 16 && sizeof(c) == 12 && sizeof(d) == 12 && sizeof(e) == 16, "lengths");
    a[11] = halved.x + doubled.y + (positive.x ? 1.0f : 0.0f) + bytes.x + pair.y;
    out[i] = a[11];
}
