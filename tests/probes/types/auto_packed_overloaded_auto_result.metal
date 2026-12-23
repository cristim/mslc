// EXPECT: valid
//
// One of two overloads is an auto function that returns a packed vector: the auto takes its packing, Apple gives 12.
auto pick(float a) { return packed_float3(a); }
float3 pick(int a, int b) { return float3(float(a + b)); }

kernel void auto_packed_overloaded_auto_result(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto chosen = pick(1.0f);
    static_assert(sizeof(chosen) == 12, "packed");
    out[i] = chosen.x;
}
