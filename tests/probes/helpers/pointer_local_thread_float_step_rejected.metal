// EXPECT: error pointer arithmetic takes an integer
// Floating-point offset on thread pointer addition is rejected, as in Apple.
kernel void pointer_local_thread_float_step_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p = a;
    thread float* q = p + 1.5f;
    out[i] = *q;
}
