// EXPECT: error sizeof of this expression is not lowered
//
// A character literal of value zero is no null pointer constant. Apple: "incompatible operand types ('float *' and
// 'char')".
kernel void sizeof_conditional_pointer_char_zero_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    static_assert(sizeof(c ? &x : '\0') == 8, "char");
    out[i] = x;
}
