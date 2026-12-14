// EXPECT: error sizeof of this expression is not lowered
//
// The enable_if in the return type is false for an int, so the template is no candidate. Apple: "no matching function
// for call to 'onlyFloat'".
template <typename X> typename enable_if<is_floating_point<X>::value, X>::type onlyFloat(X a) { return a; }

kernel void sizeof_template_call_enable_if_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(sizeof(onlyFloat(1.0f)) == 4, "float");
    static_assert(sizeof(onlyFloat(1)) == 4, "int");
    out[i] = onlyFloat(1.0f);
}
