// EXPECT: error sizeof of this expression is not lowered
//
// A float4 does not convert to the float the explicit argument makes the parameter. Apple: "no matching function for
// call to 'tid'".
template <typename X> X tid(X x) { return x; }

kernel void sizeof_template_call_explicit_mismatch_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float4 v = float4(1.0f);
    static_assert(sizeof(tid<float>(v)) == 4, "vector to scalar");
    out[i] = v.x;
}
