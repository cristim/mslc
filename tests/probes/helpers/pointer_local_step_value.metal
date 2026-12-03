// EXPECT: valid
// *p++ reads the element and moves the pointer; *--p moves first. Each stores the stepped pointer back.
// DISASM-MATCH: OpStore %[a-z0-9_]+ %[a-z0-9_]+
kernel void pointer_local_step_value(device const int* in [[buffer(0)]], device int* out [[buffer(1)]],
                                     uint i [[thread_position_in_grid]])
{
    device const int* p = in + i;
    int a = *p++;
    int b = *++p;
    out[i] = a * 2 + b + *--p;
}
