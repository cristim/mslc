// EXPECT: valid
// abs of an unsigned integer is the integer itself.
// DISASM-NOT: OpExtInst
kernel void math_abs_of_unsigned(
    device const uint* u [[buffer(0)]],
    device uint* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = abs(u[i]);
}
