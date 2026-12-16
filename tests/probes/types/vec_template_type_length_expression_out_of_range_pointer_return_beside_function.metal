// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #499: a template that would return a pointer to a vec of 5 says nothing about the call's result;
// the function is chosen and its float4 is swizzled (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int N>
static device vec<T, N + 1>* f(device vec<T, N>* p, int i) {
	return nullptr;
}

static float4 f(device float4* p, uint i) {
	return p[i];
}

kernel void k(device float4* in [[buffer(1)]], device float* out [[buffer(0)]]) {
	out[0] = f(in, 1u).x;
}
