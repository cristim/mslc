// EXPECT: valid
// A bool offset or width converts to uint, as in Apple's compiler.
kernel void math_extract_bits_bool_offset(
    device const uint* u [[buffer(0)]],
    device uint* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    bool b0 = u[i] > 3;
    bool b1 = u[i] > 7;
    out[i] = extract_bits(u[i], b0, b1) + insert_bits(u[i], u[i + 1], b1, b0);
}
