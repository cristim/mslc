// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a signature that needs the constant's value (an array bound) is read with the default.
#include <metal_stdlib>
using namespace metal;
template <int N = 2>
static float f(vec<float, N> v, float a[N]) {
	return a[N - 1] + v[N - 1];
}

kernel void k(device float* out [[buffer(0)]]) {
	float a[2] = { 1.0f, 2.0f };
	out[0] = f(float2(3.0f, 4.0f), a);
}
