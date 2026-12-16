// EXPECT: error call to "f" is ambiguous
// Refs #499: the same with the non-deduced length in the first parameter (Apple: call to 'f' is ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N + 1> v, vec<T, N> w) {
	return 1;
}

template <typename T, int N, int M>
static int f(vec<T, M> v, vec<T, N> w) {
	return 2;
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = f(float3(1.0f), float2(1.0f));
}
