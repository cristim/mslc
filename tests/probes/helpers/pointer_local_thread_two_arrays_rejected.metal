// EXPECT: error point into different arrays
// A thread pointer local names one array where it is declared; Apple takes a reassignment to another one, mslc
// refuses it rather than choosing an array at run time.
kernel void pointer_local_thread_two_arrays_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    float b[4] = { 5, 6, 7, 8 };
    thread float* p = &a[0];
    if (i > 2) p = &b[1];
    out[i] = *p;
}
