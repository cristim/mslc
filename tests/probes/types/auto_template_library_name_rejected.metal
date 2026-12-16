// EXPECT: error sizeof of this expression is not lowered
//
// An auto initialised by a call whose callee competes with a library function: Apple chooses metal::normalize, a
// float3 of 16 bytes, where this template returns a packed vector. Which one wins needs overload resolution, so the
// auto may or may not be packed and its size is refused rather than guessed. Apple accepts this.
template <typename T> packed_float3 normalize(T a) { return packed_float3(1.0f); }

kernel void auto_template_library_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float3 v = float3(1.0f, 2.0f, 3.0f);
    auto n = normalize(v);
    static_assert(sizeof(n) == 16, "a float3");
    out[i] = n.x;
}
