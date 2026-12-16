// EXPECT: error vec<T, 5> is not lowered
// Refs #499: the template binds the non-const lvalue better than the function's const reference, so
// Apple chooses it and its vec of 5; mslc refuses the call rather than choosing the function.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(thread vec<T, N>& v) {
	return vec<T, N + 1>(T(9));
}

static float4 ext(const thread float4& v) {
	return v + 1.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	auto e = ext(a);
	out[0] = float(sizeof(e));
}
