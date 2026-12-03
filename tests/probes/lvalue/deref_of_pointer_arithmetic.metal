// EXPECT: valid
// *(in + 1) is the element in[1]: a pointer step bound for the access.
// DISASM: OpConvertUToPtr
kernel void deref_of_pointer_arithmetic(device float* out [[buffer(0)]],
                                         device const float* in [[buffer(1)]])
{
    out[0] = *(in + 1);
}
