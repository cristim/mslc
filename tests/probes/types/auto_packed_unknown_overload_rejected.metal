// EXPECT: error sizeof of this expression is not lowered
//
// One of two overloads returns a packed vector, and which one a call chooses is not known without evaluating it
// (Apple chooses it here and gives 12). The size of the auto is refused. Apple accepts this.
packed_float3 over(float a) { return packed_float3(a); }
float3 over(int a) { return float3(float(a)); }

kernel void auto_packed_unknown_overload_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto chosen = over(1.0f);
    static_assert(sizeof(chosen) == 12, "packed");
    out[i] = chosen.x;
}
