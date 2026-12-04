// EXPECT: error is used as a value
// Passing a thread pointer local to a helper is not lowered (Apple accepts it).
float first(thread float* p) { return p[0]; }
kernel void pointer_local_thread_passed_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p = a + 1;
    out[i] = first(p);
}
