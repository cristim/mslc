// EXPECT: error call to "f" is ambiguous
// Refs #499: a non-deduced length is not ordered against a deduced one (Apple: call to 'f' is ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static int f(vec<T, N> v, vec<T, N + 1> w) {
	return 1;
}

template <typename T, int N, int M>
static int f(vec<T, N> v, vec<T, M> w) {
	return 2;
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = f(float2(1.0f), float3(1.0f));
}
