// EXPECT: error sizeof of this expression is not lowered
//
// Any name the library's headers declare in metal competes, a class template too. Apple: "reference to
// 'numeric_limits' is ambiguous".
template <typename X> half numeric_limits(X a) { return 1.0h; }

kernel void sizeof_template_call_library_class_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(numeric_limits(x)) == 2, "ambiguous");
    out[i] = x;
}
