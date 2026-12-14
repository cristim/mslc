// EXPECT: error not a power of 2
//
// The power-of-two test comes before the size test: 4294967297 reports the former, as Apple does.
struct alignas(4294967297) S { float a; };
kernel void alignas_not_power_of_two_large_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0;
}
