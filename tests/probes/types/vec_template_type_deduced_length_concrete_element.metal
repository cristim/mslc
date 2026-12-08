// EXPECT: valid
// DISASM: OpEntryPoint
#include <metal_stdlib>
using namespace metal;

template <int N>
static float first(vec<float, N> v) {
	return v[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = first(float2(1.0f, 2.0f)) + first(float4(3.0f));
}
