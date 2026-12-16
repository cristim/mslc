// EXPECT: error requested alignment must be 4294967296 bytes or smaller
//
// Apple refuses it with the same words.
struct alignas(1L << 33) S { float a; };
kernel void alignas_long_too_large_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
