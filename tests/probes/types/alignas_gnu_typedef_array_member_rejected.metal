// EXPECT: error has elements of a type aligned to 16 whose total size is not a multiple of it
//
// Apple accepts it and pads the array: sizeof(f16[5]) is 32, so c is at offset 32 and sizeof(S) is 48, with the
// elements still 4 bytes apart. mslc lays an array out by its stride alone, so it refuses the member; an array
// whose size is a multiple of the alignment (f16 a[4]) needs no padding and is accepted.
typedef float __attribute__((aligned(16))) f16;
struct S { f16 a[5]; char c; };
kernel void alignas_gnu_typedef_array_member_rejected(device float *out [[buffer(0)]], device S *ps [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    out[i] = ps[i].a[4];
}
