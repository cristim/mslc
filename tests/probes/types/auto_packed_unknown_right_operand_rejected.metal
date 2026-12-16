// EXPECT: error sizeof of this expression is not lowered
//
// The right operand is an untyped shift of a packed vector, so the sum is not typed and may be packed (it is not: the
// left operand decides and Apple gives 16). The size of the auto is refused. Apple accepts this.
kernel void auto_packed_unknown_right_operand_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int3 iv = int3(1);
    packed_int3 pi = packed_int3(1);
    auto sum = iv + (pi << 1);
    static_assert(sizeof(sum) == 16, "unpacked");
    out[i] = sum.x;
}
