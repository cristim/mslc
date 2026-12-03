// EXPECT: error mul24 takes 8, 16 or 32-bit integers
kernel void math_mul24_of_long_rejected(
    device const long* s [[buffer(0)]],
    device long* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = mul24(s[i], s[i + 1]);
}
