// EXPECT: valid
//
// sizeof and alignof of an elaborated struct type, "sizeof(struct F)". Apple accepts it.
struct F { float a; alignas(16) float b; };
static_assert(sizeof(struct F) == 32 && alignof(struct F) == 16, "elaborated");
kernel void elaborated_struct_sizeof(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(sizeof(struct F));
}
