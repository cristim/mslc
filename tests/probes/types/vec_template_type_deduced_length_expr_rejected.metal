// EXPECT: error no matching function for call to "f"
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static T f(vec<T, N + 1> v) {
	return v[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float3(1.0f));
}
