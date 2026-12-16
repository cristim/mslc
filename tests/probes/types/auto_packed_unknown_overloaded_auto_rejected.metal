// EXPECT: error sizeof of this expression is not lowered
//
// One of two overloads is an auto function that returns a packed vector. Its result is deduced once the call is
// lowered, so the auto initialised with the call is known to be possibly packed (it is: Apple gives 12), and its size
// is refused since the call itself is not typed. Apple accepts this.
auto pick(float a) { return packed_float3(a); }
float3 pick(int a, int b) { return float3(float(a + b)); }

kernel void auto_packed_unknown_overloaded_auto_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto chosen = pick(1.0f);
    static_assert(sizeof(chosen) == 12, "packed");
    out[i] = chosen.x;
}
