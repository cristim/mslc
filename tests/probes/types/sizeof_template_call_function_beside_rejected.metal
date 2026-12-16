// EXPECT: error sizeof of this expression is not lowered
//
// A function beside the template: which one the call chooses needs its arguments evaluated, which sizeof does not
// do. Apple accepts it (1); mslc is deliberately stricter and says so.
template <typename X> X pick(X a) { return a; }
float4 pick(float4 a, int b) { return a; }

kernel void sizeof_template_call_function_beside_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    char c = 1;
    static_assert(sizeof(pick(c)) == 1, "the template");
    out[i] = c;
}
