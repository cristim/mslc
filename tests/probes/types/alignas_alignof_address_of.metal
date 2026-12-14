// EXPECT: valid
//
// alignof(&x) is the alignment of a pointer, 8. Apple agrees.
kernel void alignas_alignof_address_of(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    static_assert(alignof(&x) == 8, "local");
    static_assert(alignof(&out[1]) == 8, "element");
    out[i] = x;
}
