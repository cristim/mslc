// EXPECT: valid
//
// One of two templates returns auto, here a packed vector: the auto takes its packing, Apple gives 12.
template <typename T> auto make(T a) { return packed_float3(a); }
template <typename T> float3 make(T a, T b) { return float3(a); }

kernel void auto_packed_template_auto_result(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto made = make(1.0f);
    static_assert(sizeof(made) == 12, "packed");
    out[i] = made.x;
}
