// EXPECT: valid
//
// Unlike alignas, aligned below the natural alignment is no error: it has no effect. Apple: A=4.
struct __attribute__((aligned(2))) S { float a; };
struct __attribute__((aligned(1))) T { float a; };
static_assert(alignof(S) == 4 && alignof(T) == 4, "unchanged");
static_assert(sizeof(S) == 4, "size");
kernel void alignas_gnu_aligned_below_natural_valid(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = s[0].a;
}
