// EXPECT: valid
// DISASM: OpEntryPoint
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static T first(vec<T, N> v) {
	return v[0];
}

template <typename T, int N>
static bool ANGLE_equal(metal::vec<T, N> u, metal::vec<T, N> v) {
	return metal::all(u == v);
}

template <typename T, int N>
static bool ANGLE_notEqual(metal::vec<T, N> u, metal::vec<T, N> v) {
	return !ANGLE_equal(u, v);
}

kernel void k(device float* out [[buffer(0)]]) {
	float a = first(float2(1.0f, 2.0f));
	float b = first(float3(3.0f, 4.0f, 5.0f));
	int c = first(int2(6, 7));
	bool eq = ANGLE_equal(float4(1.0f), float4(1.0f));
	bool ne = ANGLE_notEqual(int2(1, 2), int2(1, 3));
	out[0] = a + b + float(c) + (eq && ne ? 1.0f : 0.0f);
}
