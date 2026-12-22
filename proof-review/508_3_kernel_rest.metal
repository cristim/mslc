// EXPECT: simdgroups_per_threadgroup, simdgroup_index, quadgroups_per_threadgroup, dispatch counts: all OpISub %int
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device float* f [[buffer(1)]], device half* h [[buffer(2)]], ushort a [[simdgroups_per_threadgroup]], ushort b [[simdgroup_index_in_threadgroup]], ushort c [[quadgroups_per_threadgroup]], ushort d [[dispatch_simdgroups_per_threadgroup]], ushort e [[dispatch_quadgroups_per_threadgroup]]) {
o[0]=a-9; o[1]=b-9; o[2]=c-9; o[3]=d-9; o[4]=e-9;
}
