// EXPECT: error vec<T, 5> is not lowered
// Refs #499: the chosen template's own signature is refused, not only a use of the type in its body
// (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return {};
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	auto e = ext(a);
	out[0] = float(sizeof(e));
}
