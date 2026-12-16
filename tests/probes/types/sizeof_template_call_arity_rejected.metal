// EXPECT: error sizeof of this expression is not lowered
//
// More arguments than the template has parameters. Apple: "no matching function for call to 'tid'".
template <typename X> X tid(X x) { return x; }

kernel void sizeof_template_call_arity_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(tid(x, x)) == 4, "two arguments");
    out[i] = x;
}
