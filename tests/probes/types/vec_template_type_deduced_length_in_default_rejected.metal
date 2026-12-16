// EXPECT: error deducing the length N of vec<T, N> from an argument is not lowered
// Refs #499: a default that names vec<float, N> where the signature needs the default's value (an array
// bound) is read before N is deduced. Apple accepts; mslc says so rather than guess a width.
#include <metal_stdlib>
using namespace metal;
template <int N, int M = sizeof(vec<float, N>)>
static float f(vec<float, N> v, float a[M]) {
	return v[0] + a[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	float a[8] = { 1.0f };
	out[0] = f(float2(1.0f, 2.0f), a);
}
