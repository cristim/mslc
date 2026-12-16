// EXPECT: error sizeof of this expression is not lowered
//
// A scoped enumerator does not convert to float. Apple: "no matching function for call to 'tid'".
enum class K { ka, kb };
template <typename X> X tid(X x) { return x; }

kernel void sizeof_template_call_scoped_enumerator_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(sizeof(tid<float>(K::ka)) == 4, "scoped");
    out[i] = 1.0f;
}
