// EXPECT: valid
// DISASM: OpEntryPoint
#include <metal_stdlib>
using namespace metal;

template <typename T>
struct Box {
	T value;
};

template <typename T, int N>
static T unbox(Box<vec<T, N>> b) {
	return b.value[0];
}

template <int N>
static float unbox_float(Box<vec<float, N>> b) {
	return b.value[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	Box<float3> a;
	a.value = float3(1.0f, 2.0f, 3.0f);
	Box<int2> c;
	c.value = int2(4, 5);
	out[0] = unbox(a) + float(unbox(c)) + unbox_float(a);
}
