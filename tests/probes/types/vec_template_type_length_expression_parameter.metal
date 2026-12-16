// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: vec<T, N + 1> as a parameter deduces no length; N comes from the other parameter and the
// argument has to be the vector of N + 1 (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static T f(vec<T, N> v, vec<T, N + 1> w) {
	static_assert(N == 2, "deduced from the first parameter");
	return v[N - 1] + w[N];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f, 2.0f), float3(3.0f, 4.0f, 5.0f));
}
