// EXPECT: error sizeof of this expression is not lowered
//
// One type parameter cannot be a float and an int. Apple: "no matching function for call to 'same'".
template <typename X> X same(X a, X b) { return a; }

kernel void sizeof_template_call_conflicting_deduction_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(same(x, 1)) == 4, "two types");
    out[i] = x;
}
