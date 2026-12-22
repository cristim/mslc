// EXPECT: valid
//
// A shift of a packed vector is packed, and so is an auto of it: Apple gives 12.
kernel void auto_packed_shift(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto shifted = pi << 1;
    static_assert(sizeof(shifted) == 12, "packed");
    out[i] = shifted.x;
}
