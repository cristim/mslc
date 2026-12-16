// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a template that takes a non-const reference cannot bind a const lvalue or an rvalue, so
// the const-reference function is chosen for those (Apple: accepted, each result is a float4).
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
	const float4 q = float4(5.0f);
	float4 e1 = ext(q);
	float4 e2 = ext(a * 2.0f);
	out[0] = e1.w + e2.w;
}
