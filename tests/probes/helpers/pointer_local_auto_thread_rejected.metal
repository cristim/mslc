// EXPECT: error taking an address with '&' is not supported
// auto of a thread pointer is as unlowered as the thread pointer local it deduces.
kernel void pointer_local_auto_thread_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float local[4] = { 1, 2, 3, 4 };
    auto p = &local[1];
    out[i] = p[1];
}
