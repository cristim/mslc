// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: an explicit specialization of a template whose length has a default (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = 2>
static int f(vec<T, N> v) {
	return N;
}

template <>
int f<float, 3>(float3 v) {
	return 30;
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = float(f(float3(1.0f)) + f(float2(1.0f)) + f(int4(1)));
}
