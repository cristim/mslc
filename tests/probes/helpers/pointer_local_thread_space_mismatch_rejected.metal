// EXPECT: error does not convert between address spaces
// A thread pointer cannot point into threadgroup memory, as in Apple.
kernel void pointer_local_thread_space_mismatch_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    threadgroup float tile[4];
    thread float* p = &tile[0];
    out[i] = *p;
}
