// EXPECT: error no matching function for call to "f"
// Refs #499: a device lvalue does not bind thread vec<T, N + 1>& (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, thread vec<T, N + 1>& w) {
	return v[0] + w[N];
}

kernel void k(device float3* in [[buffer(1)]], device float* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f, 2.0f), in[0]);
}
