// EXPECT: error is not a pointer into an array
// A pointer into a row of a two-dimensional array is not lowered (Apple accepts it).
kernel void pointer_local_thread_row_rejected(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float m[2][2] = { { 1, 2 }, { 3, 4 } };
    thread float* p = &m[1][0];
    out[i] = *p;
}
