// EXPECT: error vec<T, 5> is not lowered
// Refs #499: explicit arguments name the template, and with it Apple's vec of 5 (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(T(9));
}

static float4 ext(float4 v) {
	return v + 1.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	auto e = ext<float, 4>(a);
	out[0] = float(sizeof(e));
}
