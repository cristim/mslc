// EXPECT: error alignof of this expression is not lowered
//
// alignof of a call to a function template needs its return type, which mslc does not deduce for an unevaluated
// operand. Apple accepts it (alignof 4); mslc is deliberately stricter and says so.
template <typename X> float f(X x) { return x; }
kernel void alignas_alignof_template_call_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(alignof(f(1.0f)) == 4, "call");
    out[i] = 1.0f;
}
