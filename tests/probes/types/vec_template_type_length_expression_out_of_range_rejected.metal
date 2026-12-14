// EXPECT: error vec<T, 5> is not lowered
// Refs #499: Apple accepts a vec of 5 (and of 1) as a type; mslc has no such vector and says so, also
// where another overload would have been chosen (known-issues.md).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(T(9));
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = ext(float4(1.0f, 2.0f, 3.0f, 4.0f)).x;
}
