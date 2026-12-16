// EXPECT: error candidates: template f(float4,thread unlowered vec<T, 5>*)
// Refs #499: alone, the template takes no float4 array for its pointer to a vec of 5: no matching
// function, with the candidate listed under the pointer's own address space (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, thread vec<T, N + 1>* p) {
	return 1;
}

kernel void k(device int* out [[buffer(0)]]) {
	float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
	float4 arr[2] = { a, a };
	out[0] = f(a, arr);
}
