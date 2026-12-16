// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a pointer to a vec of 5 keeps its address space in the instance's signature, takes no
// argument, and the function beside the template is chosen, for thread, threadgroup, device and
// constant pointers (Apple: accepted, each result is the function's float4).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, thread vec<T, N + 1>* p) {
	return 1;
}

static float4 f(float4 v, thread float4* p) {
	return v + p[0];
}

template <typename T, int N>
static int g(vec<T, N> v, device vec<T, N + 1>* p) {
	return 1;
}

static float4 g(float4 v, device float4* p) {
	return v + p[0];
}

template <typename T, int N>
static int h(vec<T, N> v, constant vec<T, N + 1>* p) {
	return 1;
}

static float4 h(float4 v, constant float4* p) {
	return v + p[0];
}

template <typename T, int N>
static int t(vec<T, N> v, threadgroup vec<T, N + 1>* p) {
	return 1;
}

static float4 t(float4 v, threadgroup float4* p) {
	return v + p[0];
}

kernel void k(device float4* in [[buffer(1)]], constant float4* cin [[buffer(2)]], device float* out [[buffer(0)]]) {
	threadgroup float4 tg[2];
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 arr[2] = { a, a };
	tg[0] = a;
	float4 r1 = f(a, arr);
	float4 r2 = g(a, in);
	float4 r3 = h(a, cin);
	float4 r4 = t(a, tg);
	out[0] = r1.x + r2.x + r3.x + r4.x;
}
