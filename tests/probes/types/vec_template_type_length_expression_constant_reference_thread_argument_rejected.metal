// EXPECT: error no matching function for call to "f"
// Refs #499: a thread lvalue does not bind constant vec<T, N + 1>& (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, constant vec<T, N + 1>& w) {
	return v[0] + w[N];
}

kernel void k(device float* out [[buffer(0)]]) {
	float3 b = float3(1.0f);
	out[0] = f(float2(1.0f, 2.0f), b);
}
