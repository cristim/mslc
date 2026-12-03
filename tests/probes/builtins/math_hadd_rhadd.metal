// EXPECT: valid
// hadd is (x & y) + ((x ^ y) >> 1) and rhadd is (x | y) - ((x ^ y) >> 1); the shift is arithmetic for a signed type.
// DISASM: OpShiftRightArithmetic %int
// DISASM: OpShiftRightLogical %uchar
// DISASM-MATCH: OpBitwiseAnd %int
// DISASM-MATCH: OpBitwiseOr %uchar
kernel void math_hadd_rhadd(
    device const int* s [[buffer(0)]],
    device const uchar* u [[buffer(1)]],
    device int* sout [[buffer(2)]],
    device uchar* uout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    sout[i] = hadd(s[i], s[i + 1]);
    uout[i] = rhadd(u[i], u[i + 1]);
}
