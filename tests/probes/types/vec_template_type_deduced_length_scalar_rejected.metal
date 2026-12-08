// EXPECT: error no matching function for call to "first"
#include <metal_stdlib>
using namespace metal;

template <typename T, int N>
static T first(vec<T, N> v) {
	return v[0];
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = first(1.0f);
}
