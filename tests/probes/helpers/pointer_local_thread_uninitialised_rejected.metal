// EXPECT: error has no initialiser
// A thread pointer local without an initialiser has no array to name (Apple accepts it).
kernel void pointer_local_thread_uninitialised_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    thread float* p;
    p = a;
    out[i] = *p;
}
