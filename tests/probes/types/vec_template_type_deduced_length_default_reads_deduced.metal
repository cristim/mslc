// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a default that reads a deduced length is evaluated after deduction (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N, int M = N + 1>
static vec<T, M> grow(vec<T, N> v) {
	static_assert(N == 3 && M == 4, "M is read from the deduced N");
	return vec<T, M>(v, T(M));
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 v = grow(float3(1.0f, 2.0f, 3.0f));
	out[0] = v.w;
}
