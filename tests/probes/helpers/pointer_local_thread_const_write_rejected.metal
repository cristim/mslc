// EXPECT: error cannot assign through a pointer to const
// A store through a thread pointer to const is an error, as in Apple.
kernel void pointer_local_thread_const_write_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread const float* p = a;
    p[1] = 0;
    out[i] = a[1];
}
