// EXPECT: error sizeof of this expression is not lowered
//
// A shift of a packed vector is not typed without evaluating it, so whether the auto is packed is not known: Apple
// gives 12, an unpacked int3 would be 16. The size is refused rather than guessed. Apple accepts this.
kernel void auto_packed_unknown_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto shifted = pi << 1;
    static_assert(sizeof(shifted) == 12, "packed");
    out[i] = shifted.x;
}
