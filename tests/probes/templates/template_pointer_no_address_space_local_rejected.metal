// EXPECT: error pointer type must have explicit address space qualifier
//
// The template is never instantiated. Apple refuses it where it is written, with the same words.
template <typename T> T h(T a)
{
    T *p;
    return a;
}
kernel void template_pointer_no_address_space_local_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
