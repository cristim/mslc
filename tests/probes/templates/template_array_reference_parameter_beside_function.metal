// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a template taking a reference to an array ("T (&a)[2]") is not lowered, but it is ranked:
// it takes no int, and it ties with a function taking the array as a pointer, which wins the tie
// (Apple: accepted, the results are the functions' float4 and float3).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, thread vec<T, N + 1> (&a)[2]) {
	return 1;
}

static float4 f(float4 v, int s) {
	return v + float(s);
}

static float3 f(float2 v, thread float3* p) {
	return p[0] + v.x;
}

kernel void k(device float* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float3 arr[2] = { float3(1.0f), float3(2.0f) };
	float4 r1 = f(a, 3);
	float3 r2 = f(a.xy, arr);
	out[0] = r1.x + r2.x;
}
