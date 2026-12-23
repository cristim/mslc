// EXPECT: error a pointer to atomics is read and written only by the atomic_*_explicit functions
// A plain read through a pointer to an atomic is refused, as in Apple; it was a silent ordinary load.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_pointer_element_read_rejected(device atomic_uint* p [[buffer(0)]], device uint* out [[buffer(1)]])
{
    device atomic_uint* q = p + 1;
    out[0] = q[0];
}
