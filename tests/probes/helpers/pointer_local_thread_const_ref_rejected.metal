// EXPECT: error is const or in constant memory
// Passing *cp through a const thread pointer to a mutable reference parameter is rejected.
void mutate(thread float& x) { x = 9.0f; }
kernel void pointer_local_thread_const_ref_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[2] = { 1.0f, 2.0f };
    const thread float* cp = a;
    mutate(*cp);
    out[i] = a[0];
}
