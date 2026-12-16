// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a length with a default is deduced from the vector first (Apple: accepted, N is 4).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = 2>
static T last(vec<T, N> v) {
	static_assert(N == 4, "the deduced length, not the default");
	return v[N - 1];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = last(float4(1.0f, 2.0f, 3.0f, 4.0f));
}
