// MSL 4.1 section 5.1.10: overloads of one name are looked up on both sides by their final names, and each has its
// own buffers.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=5 cases=2 elems=64

[[host_name("ov_uint")]] kernel void ov(device const uint* in [[buffer(0)]], device uint* out [[buffer(1)]],
	uint i [[thread_position_in_grid]]) { out[i] = in[i] + 1u; }
[[host_name("ov_int")]] kernel void ov(device const int* in [[buffer(2)]], device int* out [[buffer(0)]],
	uint i [[thread_position_in_grid]]) { out[i] = in[i] >> 1; }
kernel void ov(device const ushort* in [[buffer(1)]], device ushort* out [[buffer(3)]],
	uint i [[thread_position_in_grid]]) { out[i] = ushort(in[i] ^ ushort(5)); }
