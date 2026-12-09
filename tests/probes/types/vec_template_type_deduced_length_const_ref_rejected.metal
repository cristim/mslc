// EXPECT: error no matching function for call to "first"
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static T first(thread vec<T, N>* p) {
	return (*p)[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	const float3 a[2] = { float3(1.0f), float3(2.0f) };
	out[0] = first(a);
}
