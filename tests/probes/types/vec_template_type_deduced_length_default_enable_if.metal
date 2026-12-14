// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: an enable_if default after the length reads the deduced length, not its default: the
// template takes the float4 and drops out for the float2 (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = 2, typename = enable_if_t<(N > 2)>>
static int g(vec<T, N> v) {
	return N;
}

static float2 g(float2 v) {
	return v;
}

kernel void k(device float* out [[buffer(0)]]) {
	int n = g(float4(1.0f));
	float2 v = g(float2(1.0f));
	out[0] = float(n) + v.x;
}
