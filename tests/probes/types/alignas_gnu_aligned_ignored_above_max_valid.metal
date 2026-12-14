// EXPECT: valid
//
// aligned follows the same value rule as alignas: 2^28 is honoured, 2^29 to 2^32 are ignored. Apple: A=4 for 2^29.
struct __attribute__((aligned(536870912))) S { float a; };
struct __attribute__((aligned(268435456))) H { float a; };
static_assert(alignof(S) == 4, "ignored");
static_assert(alignof(H) == 268435456, "honoured");
kernel void alignas_gnu_aligned_ignored_above_max_valid(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = s[0].a;
}
