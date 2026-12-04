// EXPECT: valid
// DISASM-NOT: OpConvertUToPtr
// auto of &local[1] is a thread pointer local: the array it points into plus an int offset, no pointer variable.
kernel void pointer_local_auto_thread(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float local[4] = { 1, 2, 3, 4 };
    auto p = &local[1];
    out[i] = p[1];
}
