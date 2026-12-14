// EXPECT: error sizeof of this expression is not lowered
//
// A function template named as a library function competes with it: for a float3 Apple chooses metal::length, a
// float, not this template's half (sizeof is 4). Which one wins needs overload resolution, so the size is refused
// rather than read from the template.
template <typename T> half length(T a) { return 1.0h; }

kernel void sizeof_template_call_library_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float3 v = float3(1.0f);
    static_assert(sizeof(length(v)) == 4, "the library's length");
    out[i] = v.x;
}
