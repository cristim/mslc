// EXPECT: valid
// rotate is a left shift and a logical right shift by the count modulo the width, or-ed together.
// DISASM: OpShiftLeftLogical %uchar
// DISASM: OpShiftRightLogical %uchar
// DISASM: OpBitwiseOr %uint
kernel void math_rotate(
    device const int* s [[buffer(0)]],
    device const uchar* u [[buffer(1)]],
    device const uint* w [[buffer(2)]],
    device int* sout [[buffer(3)]],
    device uchar* uout [[buffer(4)]],
    device uint* wout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    sout[i] = rotate(s[i], s[i + 1]);
    uout[i] = rotate(u[i], u[i + 1]);
    wout[i] = rotate(w[i], w[i + 1]);
}
