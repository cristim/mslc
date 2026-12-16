// EXPECT: error no matching function for call to "f"
// Refs #499: a defaulted length deduced as 3 and as 4 is no candidate; the default does not settle it
// (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <int N = 2>
static float f(vec<float, N> a, vec<float, N> b) {
	return a[0] + b[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(float3(1.0f), float4(1.0f));
}
