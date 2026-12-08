// EXPECT: valid
// DISASM: OpEntryPoint
#include <metal_stdlib>
using namespace metal;

template <typename T>
static int pick(T) {
	return 1;
}

template <typename T, int N>
static int pick(vec<T, N>) {
	return 2;
}

template <typename T, int N>
static int spec(vec<T, N>) {
	return 10;
}

template <typename T>
static int spec(vec<T, 3>) {
	return 20;
}

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = pick(float3(1.0f)) + spec(float3(1.0f));
}
