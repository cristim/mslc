// EXPECT: error static assertion failed: the argument's type
//
// Negative control for alignas_alignof_template_call: tid(c) returns a char, 1 byte. Apple: "static assertion failed
// due to requirement 'sizeof (tid(c)) == 4'".
template <typename X> X tid(X x) { return x; }

kernel void sizeof_template_call_static_assert_failed_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    char c = 1;
    static_assert(sizeof(tid(c)) == 4, "the argument's type");
    out[i] = c;
}
