// EXPECT: valid
// Apple promotes a narrow scalar to int and returns an int.
// DISASM: OpSConvert %int
// DISASM: OpIMul %int
kernel void math_mul24_mad24_narrow(
    device const short* s [[buffer(0)]],
    device short* so [[buffer(1)]],
    device const uchar* u [[buffer(2)]],
    device uchar* uo [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    so[i] = mad24(s[i], s[i + 1], s[i + 2]);
    uo[i] = mul24(u[i], u[i + 1]);
}
