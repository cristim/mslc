// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a function beside the template wins where both fit; the template takes the other widths
// (Apple: accepted). The result types tell which was chosen.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, vec<T, N + 1> w) {
	return 1;
}

static float3 f(float2 v, float3 w) {
	return w;
}

kernel void k(device float* out [[buffer(0)]]) {
	float3 a = f(float2(1.0f), float3(1.0f));
	int b = f(float3(1.0f), float4(1.0f));
	out[0] = a.z + float(b);
}
