// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: thread vec<T, N + 1>* takes an array of the vector of N + 1 (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, thread vec<T, N + 1>* p) {
	return v[N - 1] + p[1][N];
}

kernel void k(device float* out [[buffer(0)]]) {
	float3 a[2] = { float3(1.0f, 2.0f, 3.0f), float3(4.0f, 5.0f, 6.0f) };
	out[0] = f(float2(1.0f, 2.0f), a);
}
