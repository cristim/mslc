// EXPECT: error a pointer to a single variable
kernel void pointer_local_single_variable_step_rejected(device float* out [[buffer(0)]])
{
    float x = 1;
    thread float* p = &x;
    out[0] = p[1];
}
