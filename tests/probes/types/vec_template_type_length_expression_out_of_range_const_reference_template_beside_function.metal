// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a const-reference template ties with a const-reference function and loses to one that
// binds the non-const lvalue (Apple: accepted, each result is a float4).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(const thread vec<T, N>& v) {
	return vec<T, N + 1>(T(9));
}

static float4 ext(const thread float4& v) {
	return v + 1.0f;
}

template <typename T, int N>
static vec<T, N + 1> grow(const thread vec<T, N>& v) {
	return vec<T, N + 1>(T(9));
}

static float4 grow(thread float4& v) {
	return v + 2.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 e1 = ext(a);
	float4 e2 = grow(a);
	out[0] = e1.w + e2.w;
}
