// EXPECT: error pointer type must have explicit address space qualifier
//
// The template is never instantiated. Apple refuses it where it is written, with the same words.
struct S { template <typename T> float h(T *p) { return 1.0f; } };
kernel void template_pointer_no_address_space_member_template_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
