// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a return type whose length computes with the deduced N (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	vec<T, N + 1> r = vec<T, N + 1>(v, T(9));
	return r;
}

template <typename T, int N, int M>
static vec<T, N + M> cat(vec<T, N> a, vec<T, M> b) {
	return vec<T, N + M>(a, b);
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = ext(float3(1.0f, 2.0f, 3.0f));
	float3 b = ext(float2(1.0f, 2.0f));
	float4 c = cat(float2(1.0f, 2.0f), float2(3.0f, 4.0f));
	out[0] = a.w + b.z + c.w;
}
