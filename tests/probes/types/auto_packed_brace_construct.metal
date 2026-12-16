// EXPECT: valid
//
// An auto initialised with a braced list of a packed vector type is packed, as one initialised with the parenthesised
// form is; so is the result of an auto function that returns either. Apple gives 12 for the packed_float3 forms, 8
// for a packed_int2 and 16 for a float3, and 12 floats for the array.
auto single(float a) { return packed_float3(a); }
auto braced(float a) { return packed_float3{a, a, a}; }

kernel void auto_packed_brace_construct(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto a = packed_float3{1.0f, 2.0f, 3.0f};
    auto b = packed_float3{1.0f};
    auto d = packed_int2{1, 2};
    auto e = float3{1.0f, 2.0f, 3.0f};
    auto g = single(1.0f);
    auto h = braced(1.0f);
    float arr[sizeof(a)];
    static_assert(sizeof(a) == 12 && alignof(a) == 4 && sizeof(b) == 12 && sizeof(d) == 8 && sizeof(e) == 16, "lists");
    static_assert(sizeof(g) == 12 && sizeof(h) == 12 && sizeof(single(1.0f)) == 12 && sizeof(braced(1.0f)) == 12, "auto");
    static_assert(sizeof(arr) == 48, "length");
    arr[11] = a.x + b.y + d.x + e.z + g.x + h.y;
    out[i] = arr[11];
}
