// EXPECT: error cannot step the pointer "p", which is const
// const auto of &local[0] deduces a const pointer, which cannot be stepped (as in Apple).
kernel void pointer_local_thread_const_auto_step_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    const auto p = &a[0];
    p++;
    out[i] = *p;
}
