// EXPECT: error popcount takes integer scalars or vectors
kernel void math_popcount_of_float_rejected(
    device const float* f [[buffer(0)]],
    device float* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = popcount(f[i]);
}
