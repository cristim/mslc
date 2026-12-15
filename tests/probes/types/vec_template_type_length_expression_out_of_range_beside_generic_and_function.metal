// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: beside a more general template and a function, the function is chosen (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T>
static int ext(T v) {
	return 1;
}

template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(T(9));
}

static float4 ext(float4 v) {
	return v + 1.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 r = ext(a);
	out[0] = r.w;
}
