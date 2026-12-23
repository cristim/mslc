// EXPECT: valid
//
// One of two overloads returns a packed vector: the auto takes the packing of the one called, Apple gives 12.
packed_float3 over(float a) { return packed_float3(a); }
float3 over(int a) { return float3(float(a)); }

kernel void auto_packed_overload_result(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto chosen = over(1.0f);
    static_assert(sizeof(chosen) == 12, "packed");
    out[i] = chosen.x;
}
