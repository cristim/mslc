// EXPECT: error vec<T, 5> is not lowered
// Refs #499: Apple chooses the more specialized template and its vec of 5 (`float4 e = ext(a)` is its
// error "cannot initialize ... with an rvalue of type 'vec<float, 4 + 1>'"). mslc has no such vector and
// refuses the call rather than choosing the general template.
#include <metal_stdlib>
using namespace metal;
template <typename T>
static T ext(T v) {
	return v;
}

template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(T(9));
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	auto e = ext(a);
	out[0] = float(sizeof(e));
}
