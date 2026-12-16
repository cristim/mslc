// EXPECT: error sizeof of this expression is not lowered
//
// An enumerator deduces its enum, not int, so the two arguments disagree. Apple: "no matching function for call to
// 'same'".
enum E { e0, e1 };
template <typename X> X same(X a, X b) { return a; }

kernel void sizeof_template_call_enumerator_argument_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(sizeof(same(e1, 1)) == 4, "enum and int");
    out[i] = 1.0f;
}
