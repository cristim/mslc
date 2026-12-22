// EXPECT: valid
// C++17 [conv.ptr]: a literal 0 is a null pointer constant, so "float *p(0)" is a null pointer, address 0, and
// not a float 0.0 stored into a pointer variable.
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer_float %ulong_0(_[0-9]+)?
// DISASM-NOT: OpConvertUToF
kernel void construct_a_pointer_null(device float *out [[buffer(0)]],
                                      uint index [[thread_position_in_grid]])
{
    device float *p(0);
    if (p == nullptr) out[index] = 1.0;
}
