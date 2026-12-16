// EXPECT: error no matching function for call to "f"
// Refs #499: a default read from the deduced length that does not fit its parameter's type is a
// substitution failure (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;

template <int N, char M = N * 100>
static int f(vec<float, N> v) {
	return M;
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f));
}
