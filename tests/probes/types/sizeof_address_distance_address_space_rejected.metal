// EXPECT: error sizeof of this expression is not lowered
//
// A pointer to a local and a pointer into a device buffer are in different address spaces. Apple: "arithmetic
// operation with operands of type ('float *' and 'device float *') which are pointers to non-overlapping address
// spaces".
kernel void sizeof_address_distance_address_space_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(sizeof(&x - out) == 8, "thread and device");
    out[i] = x;
}
