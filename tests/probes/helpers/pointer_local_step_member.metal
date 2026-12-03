// EXPECT: valid
// (p - 1)->a, (p - 1)[0].b and *(p + 1) walk a pointer step without keeping it in a variable.
struct S { int a; int b; };
kernel void pointer_local_step_member(device const S* in [[buffer(0)]], device int* out [[buffer(1)]],
                                      uint i [[thread_position_in_grid]])
{
    device const S* p = in + i + 1;
    out[i] = (p - 1)->a + (p - 1)[0].b + (*(p + 1)).a;
}
