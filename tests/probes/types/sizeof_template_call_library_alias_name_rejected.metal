// EXPECT: error sizeof of this expression is not lowered
//
// vec is an alias template of the library, declared with "using". Apple: "reference to 'vec' is ambiguous".
template <typename X> half vec(X a) { return 1.0h; }

kernel void sizeof_template_call_library_alias_name_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(vec(x)) == 2, "ambiguous");
    out[i] = x;
}
