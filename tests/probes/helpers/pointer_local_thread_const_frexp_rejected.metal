// EXPECT: error out parameter is not writable
// Passing *cp through a const thread pointer to a builtin out-parameter is rejected.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_thread_const_frexp_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int a[2] = { 0, 0 };
    const thread int* cp = a;
    float m = frexp(1.5f, *cp);
    out[i] = int(m) + a[0];
}
