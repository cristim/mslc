// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a template whose instance would return a vec of 5 (or of 1) is a candidate on Apple, which
// has those types, and loses to a function that takes the argument as it is (Apple: accepted, the
// results are a float4 and a float).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(T(9));
}

static float4 ext(float4 v) {
	return v + 1.0f;
}

template <typename T, int N>
static vec<T, N - 1> cut(vec<T, N> v) {
	return vec<T, N - 1>(v.x);
}

static float cut(float2 v) {
	return v.y;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 r = ext(a);
	float s = cut(a.xy);
	out[0] = r.w + s;
}
