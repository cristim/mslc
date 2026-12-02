// EXPECT: valid
// clz is 31 - FindUMsb, which gives 32 for zero, since FindUMsb(0) is -1; a narrow value subtracts what widening added.
// DISASM-MATCH: OpExtInst %uint %[0-9]+ FindUMsb %
// DISASM: OpConstant %uint 24
kernel void math_clz(
    device const uint* u [[buffer(0)]],
    device const char* c [[buffer(1)]],
    device const long* l [[buffer(2)]],
    device uint* uout [[buffer(3)]],
    device char* cout [[buffer(4)]],
    device long* lout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    uout[i] = clz(u[i]);
    cout[i] = clz(c[i]);
    lout[i] = clz(l[i]);
}
