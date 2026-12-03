// EXPECT: valid
// A 64-bit mulhi is built from 32-bit word products, as Vulkan has no 64-bit extended multiply.
// DISASM-MATCH: OpUMulExtended
kernel void math_mulhi_64(
    device const long* s [[buffer(0)]],
    device const ulong2* u [[buffer(1)]],
    device long* sout [[buffer(2)]],
    device ulong2* uout [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    sout[i] = mulhi(s[i], s[i + 1]);
    uout[i] = mulhi(u[i], u[i + 1]);
}
