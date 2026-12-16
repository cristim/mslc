// EXPECT: error pointer type must have explicit address space qualifier
//
// An explicit specialization that nothing names. Apple refuses it where it is written, with the same words.
template <typename T> struct W { T a; };
template <> struct W<int> { unsigned *p; };
kernel void template_pointer_no_address_space_specialization_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
