// EXPECT: error no matching function for call to "f"
// Refs #499: N is 2 from the first argument, so the second has to be a float3 (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, vec<T, N + 1> w) {
	return v[N - 1] + w[N];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f, 2.0f), float2(3.0f, 4.0f));
}
