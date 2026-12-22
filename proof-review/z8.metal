// EXPECT valid (open: LocalSizeId; fixed: LocalSize 5 2 1, d = 3 quadgroups and size 5; a second open kernel shares SpecId 0 to 2)
#include <metal_stdlib>
using namespace metal;
kernel void open(device uint* d [[buffer(0)]], uint q [[quadgroups_per_threadgroup]]) { d[0] = q; }
[[required_threads_per_threadgroup(5, 2, 1)]] kernel void fixed(device uint* d [[buffer(0)]],
	uint q [[quadgroups_per_threadgroup]], ushort3 s [[threads_per_threadgroup]]) { d[0] = q; d[1] = s.x; }
kernel void open2(device uint* d [[buffer(0)]], uint3 s [[threads_per_threadgroup]]) { d[0] = s.x; }
