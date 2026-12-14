// EXPECT: error not a power of 2
//
// aligned(0) is refused, unlike alignas(0) which has no effect. Apple: "requested alignment is not a power of 2".
struct __attribute__((aligned(0))) S { float a; };
kernel void alignas_gnu_aligned_zero_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
