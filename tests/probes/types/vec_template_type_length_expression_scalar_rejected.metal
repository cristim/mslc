// EXPECT: error no matching function for call to "f"
// Refs #499: vec<T, N + 1> still deduces T, which a scalar argument cannot give (Apple: no matching
// function, although a float converts to a float3).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, vec<T, N + 1> w) {
	return v[N - 1] + w[N];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f, 2.0f), 1.0f);
}
