// EXPECT: valid
// auto takes the pointer's own type: a device pointer local that p[i] and p += n then step.
// DISASM: OpConvertUToPtr
kernel void pointer_local_auto(device const float* in [[buffer(0)]], device float* out [[buffer(1)]],
                               uint i [[thread_position_in_grid]])
{
    auto p = in + i;
    p += 1;
    out[i] = p[1];
}
