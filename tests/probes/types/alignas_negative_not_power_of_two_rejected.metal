// EXPECT: error requested alignment is not a power of 2
//
// The counterpart of alignas_sign_bit_ignored_valid: any negative int but INT_MIN is, read as unsigned 32-bit, no
// power of 2. Apple refuses -(1 << 29) with the same words.
struct alignas(-(1 << 29)) S { float a; };
kernel void alignas_negative_not_power_of_two_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
