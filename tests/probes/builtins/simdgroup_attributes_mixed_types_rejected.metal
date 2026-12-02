// EXPECT: error which has to be the same type as the function's other simdgroup attributes
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint lane [[thread_index_in_simdgroup]], ushort group [[simdgroup_index_in_threadgroup]])
{
	out[0] = lane + uint(group);
}
