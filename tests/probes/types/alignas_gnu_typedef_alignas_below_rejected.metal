// EXPECT: error alignas(8) on the variable "x" is less than its natural alignment, 16
//
// Apple: "requested alignment is less than minimum alignment of 16 for type 'f16' (aka 'float')". An alignas is
// held to the alignment of the typedef; the variable's own aligned is not (alignas_gnu_typedef).
typedef float __attribute__((aligned(16))) f16;
kernel void alignas_gnu_typedef_alignas_below_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    alignas(8) f16 x = 1;
    out[i] = x;
}
