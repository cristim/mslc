// EXPECT: valid
// DISASM: OpAccessChain %_ptr_Function_float
// A thread pointer local chosen by a conditional between two elements of one local array: the array is fixed at
// compile time and the conditional picks the offset, which pick[1] adds to.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_thread_conditional(device float* out [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    float local[8];
    for (uint i = 0; i < 8; ++i) { local[i] = float(i); }
    thread float* pick = gid > 1 ? &local[1] : &local[5];
    out[gid] = pick[1];
}
