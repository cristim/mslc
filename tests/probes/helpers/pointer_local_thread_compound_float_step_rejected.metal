// EXPECT: error pointer arithmetic takes an integer
// Floating-point operand on thread pointer += is rejected, as in Apple.
kernel void pointer_local_thread_compound_float_step_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p = a;
    p += 1.5f;
    out[i] = *p;
}
