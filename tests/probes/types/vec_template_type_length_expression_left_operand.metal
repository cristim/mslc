// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: the constant as the right operand of the length (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, 1 + N> ext(vec<T, N> v) {
	return vec<T, 1 + N>(v, T(9));
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 r = ext(float3(1.0f, 2.0f, 3.0f));
	out[0] = r.w;
}
