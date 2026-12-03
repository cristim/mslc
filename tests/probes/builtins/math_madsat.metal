// EXPECT: valid
// A narrow madsat clamps a 32-bit product-and-sum to the narrow range; a 32-bit one checks the high product word.
// DISASM-MATCH: OpExtInst %int %[0-9]+ SClamp %
// DISASM-MATCH: OpExtInst %uint %[0-9]+ UMin %
// DISASM: OpSMulExtended
kernel void math_madsat(
    device const short* h [[buffer(0)]],
    device const uchar* c [[buffer(1)]],
    device const int2* s [[buffer(2)]],
    device short* hout [[buffer(3)]],
    device uchar* cout [[buffer(4)]],
    device int2* sout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    hout[i] = madsat(h[i], h[i + 1], h[i + 2]);
    cout[i] = madsat(c[i], c[i + 1], c[i + 2]);
    sout[i] = madsat(s[i], s[i + 1], s[i + 2]);
}
