// EXPECT: error is const or in constant memory
// Conditional combining a pointer to const and a pointer to non-const preserves const on mutable ref calls.
void mutate(thread float& x) { x = 9.0f; }
kernel void pointer_local_thread_conditional_const_ref_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[2] = { 1.0f, 2.0f };
    thread float* p = a;
    const thread float* cp = a;
    mutate(*(i > 0u ? p : cp));
    out[i] = a[0];
}
