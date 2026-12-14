// EXPECT: error 4294967296 bytes or smaller
//
// alignas above 2^32 is an error, with Apple's text. Between 2^29 and 2^32 Apple accepts and ignores it.
struct alignas(8589934592) S { float a; };
kernel void alignas_too_large_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0;
}
