// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a parameter that would be a vec of 5 keeps the template out on Apple too; the function
// is chosen (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static float2 f(vec<T, N> v, vec<T, N + 1> w) {
	return float2(1.0f);
}

static float4 f(float4 v, float4 w) {
	return v + w;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 r = f(a, a);
	out[0] = r.w;
}
