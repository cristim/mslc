// EXPECT: error sizeof of this expression is not lowered
//
// One of two templates returns auto, which may be a packed vector (it is: Apple gives 12), and the call is not typed
// while several templates share the name. The size of the auto is refused. Apple accepts this.
template <typename T> auto make(T a) { return packed_float3(a); }
template <typename T> float3 make(T a, T b) { return float3(a); }

kernel void auto_packed_unknown_template_auto_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto made = make(1.0f);
    static_assert(sizeof(made) == 12, "packed");
    out[i] = made.x;
}
