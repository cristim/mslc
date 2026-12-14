// EXPECT: error not a power of 2
//
// aligned(3) is refused; Apple says "requested alignment is not a power of 2" as well.
struct __attribute__((aligned(3))) S { float a; };
kernel void alignas_gnu_aligned_not_power_of_two_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0;
}
