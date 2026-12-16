// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: the template takes the widths it can return and the function the one it cannot
// (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static vec<T, N + 1> ext(vec<T, N> v) {
	return vec<T, N + 1>(v, T(9));
}

static float4 ext(float4 v) {
	return v + 1.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float3 r2 = ext(a.xy);
	float4 r3 = ext(a.xyz);
	float4 r4 = ext(a);
	out[0] = r2.z + r3.w + r4.w;
}
