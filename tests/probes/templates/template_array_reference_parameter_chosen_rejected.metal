// EXPECT: error a parameter that is a reference to an array
// Refs #499: where the template taking a reference to an array is the one chosen, the call is refused
// (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, thread vec<T, N + 1> (&a)[2]) {
	return 1;
}

static int f(float4 v, int s) {
	return 2;
}

kernel void k(device int* out [[buffer(0)]]) {
	float3 arr[2] = { float3(1.0f), float3(2.0f) };
	out[0] = f(float2(1.0f, 2.0f), arr);
}
