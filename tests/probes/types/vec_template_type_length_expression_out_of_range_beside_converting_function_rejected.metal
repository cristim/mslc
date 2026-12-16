// EXPECT: error vec<T, 5> is not lowered
// Refs #499: the function needs a conversion (float to int), so Apple chooses the template and its vec
// of 5; mslc refuses the call rather than choosing the function.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v, T s) {
	return vec<T, N + 1>(s);
}

static float4 ext(float4 v, int s) {
	return v + float(s);
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	auto e = ext(a, 1.0f);
	out[0] = float(sizeof(e));
}
