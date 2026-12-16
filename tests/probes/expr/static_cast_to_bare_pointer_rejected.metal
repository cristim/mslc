// EXPECT: error pointer type must have explicit address space qualifier
//
// Apple: the same words, for "int* p" and for the cast's "int*".
kernel void static_cast_to_bare_pointer_rejected(device float* out [[buffer(0)]], device uint* in [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    int* p = static_cast<int*>(in);
    out[i] = float(p[0]);
}
