// EXPECT: error sizeof of this expression is not lowered
//
// An auto copied from an auto whose packing is not known is not known either: Apple gives 12 for both. The size is
// refused rather than guessed. Apple accepts this.
kernel void auto_packed_unknown_copy_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto shifted = pi << 1;
    auto copy = shifted;
    static_assert(sizeof(copy) == 12, "packed");
    out[i] = copy.x;
}
