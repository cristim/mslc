// EXPECT: error points at atomics
#include <metal_stdlib>
using namespace metal;
void f(threadgroup atomic_uint* a, device uint* out) { out[0] = a[1]; }
kernel void atomic_threadgroup_pointer_element_read_rejected(device uint* out [[buffer(0)]])
{
    threadgroup atomic_uint bins[4];
    f(bins, out);
}
