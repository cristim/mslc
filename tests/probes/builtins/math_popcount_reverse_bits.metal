// EXPECT: valid
// Vulkan takes OpBitCount and OpBitReverse on 32-bit operands only: a narrow value is widened, a 64-bit one split.
// DISASM: OpBitCount %uint
// DISASM: OpBitReverse %uint
// DISASM-NOT: OpBitCount %ushort
// DISASM-NOT: OpBitCount %ulong
kernel void math_popcount_reverse_bits(
    device const uint* u [[buffer(0)]],
    device const ushort* s [[buffer(1)]],
    device const ulong* l [[buffer(2)]],
    device uint* uout [[buffer(3)]],
    device ushort* sout [[buffer(4)]],
    device ulong* lout [[buffer(5)]],
    uint i [[thread_position_in_grid]])
{
    uout[i] = popcount(u[i]) + reverse_bits(u[i]);
    sout[i] = popcount(s[i]) + reverse_bits(s[i]);
    lout[i] = popcount(l[i]) + reverse_bits(l[i]);
}
