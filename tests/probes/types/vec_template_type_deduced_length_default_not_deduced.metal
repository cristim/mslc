// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a length nothing deduces takes its default, in the return type and in the body.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = 3>
static vec<T, N> splat(T x) {
	static_assert(N == 3, "the default");
	return vec<T, N>(x);
}

kernel void k(device float* out [[buffer(0)]]) {
	float3 v = splat(2.0f);
	out[0] = v.z;
}
