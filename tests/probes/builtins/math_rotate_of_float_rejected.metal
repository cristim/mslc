// EXPECT: error rotate takes integer scalars or vectors
kernel void math_rotate_of_float_rejected(
    device const float* f [[buffer(0)]],
    device float* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = rotate(f[i], f[i + 1]);
}
