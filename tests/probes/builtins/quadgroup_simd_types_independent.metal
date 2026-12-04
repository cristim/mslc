// EXPECT: valid
// Apple requires one type within the simdgroup attributes and within the quadgroup attributes, but takes the two
// groups in different types.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], ushort ql [[thread_index_in_quadgroup]], uint ds [[dispatch_simdgroups_per_threadgroup]],
	ushort qg [[quadgroup_index_in_threadgroup]], uint sl [[thread_index_in_simdgroup]]) { out[0] = ql + ds + qg + sl; }
