// EXPECT: error no matching function for call to "f"
// Refs #499: with N = 2 a Box<float4> is not the Box<vec<T, N + 1>> (Apple: no matching function).
#include <metal_stdlib>
using namespace metal;
template <typename T>
struct Box {
	T value;
};

template <typename T, int N>
static T f(vec<T, N> v, Box<vec<T, N + 1>> b) {
	return v[N - 1];
}

kernel void k(device float* out [[buffer(0)]]) {
	Box<float4> b;
	b.value = float4(1.0f);
	out[0] = f(float2(4.0f, 5.0f), b);
}
