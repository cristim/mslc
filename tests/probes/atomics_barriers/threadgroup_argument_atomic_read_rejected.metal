// EXPECT: error points at atomics, which are read and written only by the atomic_*_explicit functions
// A threadgroup atomic argument is read and written only by the atomic functions.
#include <metal_stdlib>
using namespace metal;
kernel void threadgroup_argument_atomic_read_rejected(device uint* out [[buffer(0)]],
                                                      threadgroup atomic_uint* counts [[threadgroup(0)]])
{
	out[0] = counts[0];
}
