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

kernel void k(device int* out [[buffer(0)]]) {
	out[0] = pick(float3(1.0f));
}
