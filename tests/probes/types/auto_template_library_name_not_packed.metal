// EXPECT: valid
//
// An auto initialised by a call whose callee competes with a library function is not taken for packed from the
// template's return type: Apple chooses metal::normalize, a float3 of 16 bytes.
template <typename T> packed_float3 normalize(T a) { return packed_float3(1.0f); }

kernel void auto_template_library_name_not_packed(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float3 v = float3(1.0f, 2.0f, 3.0f);
    auto n = normalize(v);
    static_assert(sizeof(n) == 16, "a float3");
    out[i] = n.x;
}
