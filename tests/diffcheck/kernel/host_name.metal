// MSL 4.1 section 5.1.10: each kernel is looked up on both sides by the name the reflection gives, so Apple's
// library has to hold the same names.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=3 cases=2 elems=64
#define SUFFIX "_macro"

uint hn_helper(uint x) { return x * 3u; }

[[host_name("hn_renamed")]] kernel void hn_source(device const uint* in [[buffer(0)]], device uint* out [[buffer(1)]],
	uint i [[thread_position_in_grid]]) { out[i] = in[i] + 1u; }
[[kernel, host_name("hn_joined" SUFFIX)]] void hn_listed(device const uint* in [[buffer(0)]],
	device uint* out [[buffer(1)]], uint i [[thread_position_in_grid]]) { out[i] = in[i] + 2u; }
[[host_name("hn_helper")]] kernel void hn_shares_helper(device const uint* in [[buffer(0)]],
	device uint* out [[buffer(1)]], uint i [[thread_position_in_grid]]) { out[i] = hn_helper(in[i]); }

// Section 5.1.11: without a host_name the specialization is looked up by the template's name.
template <typename T> kernel void hn_template(device const T* in [[buffer(0)]], device T* out [[buffer(1)]],
	uint i [[thread_position_in_grid]]) { out[i] = in[i] + T(5); }
template kernel void hn_template(device const uint*, device uint*, uint);
template [[host_name("hn_template_int"), kernel]] void hn_template(device const int*, device int*, uint);
