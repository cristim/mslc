// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a reference to a vec of 5 in thread, device or constant memory takes no argument, and the
// function beside the template is chosen (Apple: accepted, each result is the function's float4).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, thread vec<T, N + 1>& w) {
	return 1;
}

static float4 f(float4 v, thread float4& w) {
	return v + w;
}

template <typename T, int N>
static int g(vec<T, N> v, device vec<T, N + 1>& w) {
	return 1;
}

static float4 g(float4 v, float4 w) {
	return v + w;
}

template <typename T, int N>
static int h(vec<T, N> v, constant vec<T, N + 1>& w) {
	return 1;
}

static float4 h(float4 v, float4 w) {
	return v + w;
}

kernel void k(device float4* in [[buffer(1)]], constant float4* cin [[buffer(2)]], device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 b = a;
	float4 r1 = f(a, b);
	float4 r2 = g(a, in[0]);
	float4 r3 = h(a, cin[0]);
	out[0] = r1.x + r2.x + r3.x;
}
