// EXPECT: error sizeof of this expression is not lowered
//
// An integer that is not a literal zero is no null pointer constant. Apple: "incompatible operand types ('float *'
// and 'int')".
kernel void sizeof_conditional_pointer_nonzero_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    static_assert(sizeof(c ? &x : 1) == 8, "one");
    out[i] = x;
}
