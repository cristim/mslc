// EXPECT: error does not convert between address spaces
// A threadgroup pointer cannot point into thread memory, as in Apple.
kernel void pointer_local_threadgroup_space_mismatch_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float local[4] = { 1, 2, 3, 4 };
    threadgroup float* p = &local[0];
    out[i] = *p;
}
