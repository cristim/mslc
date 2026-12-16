// EXPECT: error sizeof of this expression is not lowered
//
// Two templates of one name: which one the call chooses needs its arguments evaluated, which sizeof does not do.
// Apple accepts it (1); mslc is deliberately stricter and says so.
template <typename X> X pick(X a) { return a; }
template <typename X> char pick(X a, X b) { return 0; }

kernel void sizeof_template_call_overloaded_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    char c = 1;
    static_assert(sizeof(pick(c)) == 1, "overloaded");
    out[i] = c;
}
