// EXPECT: error swizzles a value that is not a vector
kernel void pointer_local_scalar_arrow_rejected(device float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                                uint i [[thread_position_in_grid]])
{
    device float* p = in + i;
    out[i] = p->x;
}
