// EXPECT: error comparison with nullptr
// Comparing a thread pointer local with nullptr is not lowered (Apple accepts it).
kernel void pointer_local_thread_null_compare_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p = a;
    out[i] = p != nullptr ? *p : 0.0f;
}
