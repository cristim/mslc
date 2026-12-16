// EXPECT: error aligned(2) on the typedef "f2" is below the alignment of its type, 4
//
// Apple accepts it: alignof(f2) is 2 and struct S { char c; f2 f; } has f at offset 2 and size 6. A float at an
// offset that is not a multiple of 4 is not a SPIR-V buffer layout (as with packed), so mslc refuses the typedef.
typedef float __attribute__((aligned(2))) f2;
struct S { char c; f2 f; };
kernel void alignas_gnu_typedef_below_natural_rejected(device float *out [[buffer(0)]], device S *ps [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = ps[i].f;
}
