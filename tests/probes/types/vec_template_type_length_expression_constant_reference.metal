// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: constant vec<T, N + 1>& binds a constant-memory lvalue of the vector of N + 1
// (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, constant vec<T, N + 1>& w) {
	return v[0] + w[N];
}

kernel void k(constant float3* in [[buffer(1)]], device float* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f, 2.0f), in[0]);
}
