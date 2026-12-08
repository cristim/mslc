// EXPECT: error no matching function for call to "ANGLE_equal"
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static bool ANGLE_equal(metal::vec<T, N> u, metal::vec<T, N> v) {
	return metal::all(u == v);
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = ANGLE_equal(float2(1.0f), float3(1.0f)) ? 1 : 0;
}
