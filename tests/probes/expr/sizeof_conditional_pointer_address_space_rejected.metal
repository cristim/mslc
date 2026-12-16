// EXPECT: error sizeof of this expression is not lowered
//
// Pointers into different address spaces have no common type. Apple: "incompatible operand types ('float *' and
// 'device float *')".
kernel void sizeof_conditional_pointer_address_space_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    static_assert(sizeof(c ? &x : &out[i]) == 8, "thread and device");
    out[i] = x;
}
