// EXPECT: valid
//
// An auto copied from an auto of a packed shift is packed: Apple gives 12.
kernel void auto_packed_shift_copy(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto shifted = pi << 1;
    auto copy = shifted;
    static_assert(sizeof(copy) == 12, "packed");
    out[i] = copy.x;
}
