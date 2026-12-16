// EXPECT: error sizeof of this expression is not lowered
//
// as_type is the library's cast, which the headers do not declare as a function. Apple refuses the template itself
// ("expected unqualified-id"); mslc refuses to size a call of it.
template <typename X> half as_type(X a) { return 1.0h; }

kernel void sizeof_template_call_as_type_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(as_type<int>(x)) == 2, "the template");
    out[i] = x;
}
