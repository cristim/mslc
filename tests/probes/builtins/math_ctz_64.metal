// EXPECT: valid
// A 64-bit ctz asks the high word only when the low one is zero, and counts 64 for zero.
// DISASM-MATCH: OpExtInst %uint %[0-9]+ FindILsb %
// DISASM: OpConstant %uint 32
kernel void math_ctz_64(
    device const ulong* l [[buffer(0)]],
    device const long2* v [[buffer(1)]],
    device ulong* lout [[buffer(2)]],
    device long2* vout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    lout[i] = ctz(l[i]);
    vout[i] = ctz(v[i]);
}
