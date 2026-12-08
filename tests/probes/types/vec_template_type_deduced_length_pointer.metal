// EXPECT: valid
// DISASM: OpEntryPoint
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static T first(thread vec<T, N>* p) {
	return (*p)[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	float3 a[2] = { float3(1.0f, 2.0f, 3.0f), float3(4.0f, 5.0f, 6.0f) };
	out[0] = first(a);
}
