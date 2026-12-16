// EXPECT: error no matching function for call to "f"
// Refs #499: a parenthesized constant is an expression, which deduces nothing (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, (N)> v) {
	return v[N - 1];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float3(1.0f, 2.0f, 3.0f));
}
