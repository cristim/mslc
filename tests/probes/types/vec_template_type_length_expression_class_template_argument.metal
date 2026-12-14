// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: Box<vec<T, N + 1>> takes the instance over the vector of N + 1 (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T>
struct Box {
	T value;
};

template <typename T, int N>
static T f(vec<T, N> v, Box<vec<T, N + 1>> b) {
	return v[N - 1] + b.value[N];
}

kernel void k(device float* out [[buffer(0)]]) {
	Box<float3> b;
	b.value = float3(1.0f, 2.0f, 3.0f);
	out[0] = f(float2(4.0f, 5.0f), b);
}
