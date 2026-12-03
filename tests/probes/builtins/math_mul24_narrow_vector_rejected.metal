// EXPECT: error mul24 of a vector of 8 or 16-bit integers has no overload
kernel void math_mul24_narrow_vector_rejected(device const short4* s [[buffer(0)]],
    device short4* out [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = mul24(s[i], s[i + 1]);
}
