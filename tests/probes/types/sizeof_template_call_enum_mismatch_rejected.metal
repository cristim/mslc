// EXPECT: error sizeof of this expression is not lowered
//
// An enum variable and an int are two types for one type parameter. Apple: "no matching function for call to
// 'same'".
enum E { e0, e1 };
template <typename X> X same(X a, X b) { return a; }

kernel void sizeof_template_call_enum_mismatch_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    E e = e1;
    static_assert(sizeof(same(e, 1)) == 4, "enum and int");
    out[i] = float(e);
}
