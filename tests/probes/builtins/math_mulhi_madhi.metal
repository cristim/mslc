// EXPECT: valid
// A 32-bit mulhi is the high word of an extended multiply; a 16-bit one is a 32-bit product shifted down.
// DISASM-MATCH: OpSMulExtended %_struct_[0-9]+ %
// DISASM-MATCH: OpUMulExtended %_struct_[0-9]+ %
// DISASM: OpCompositeExtract %int
// DISASM: OpConstant %uint 16
kernel void math_mulhi_madhi(
    device const int* s [[buffer(0)]],
    device const uint2* u [[buffer(1)]],
    device const ushort* h [[buffer(2)]],
    device int* sout [[buffer(3)]],
    device uint2* uout [[buffer(4)]],
    device ushort* hout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    sout[i] = mulhi(s[i], s[i + 1]);
    uout[i] = madhi(u[i], u[i + 1], u[i + 2]);
    hout[i] = mulhi(h[i], h[i + 1]);
}
