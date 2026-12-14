// EXPECT: valid
//
// aligned after an array field's length raises the field and the struct, like alignas after the name. Apple:
// alignof 16, sizeof 16.
struct S { float a[2] __attribute__((aligned(16))); char c; };
struct T { char c; float a[2] __attribute__((aligned(16))); };
static_assert(alignof(S) == 16 && sizeof(S) == 16, "S");
static_assert(alignof(T) == 16 && sizeof(T) == 32, "T");
kernel void alignas_gnu_aligned_array_field(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
