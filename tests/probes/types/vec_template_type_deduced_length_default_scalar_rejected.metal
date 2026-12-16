// EXPECT: error no matching function for call to "f"
// Refs #499: a scalar deduces no length, and the default does not make the parameter a float2 the
// scalar converts to (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <int N = 2>
static float f(vec<float, N> a) {
	return a[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(1.0f);
}
