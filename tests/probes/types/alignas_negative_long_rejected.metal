// EXPECT: error requested alignment is not a power of 2
//
// Only an int INT_MIN is read as the unsigned 2^31. The long -2147483648 is, as an unsigned 64-bit value, no power
// of 2. Apple refuses it with the same words.
struct alignas(-(1L << 31)) S { float a; };
kernel void alignas_negative_long_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
