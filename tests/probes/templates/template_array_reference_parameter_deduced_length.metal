// EXPECT: valid
// MSL 2.12.1.3, C++17: the length of a referenced array is deduced, from a local array and from a buffer declared with it; each
// length is an instance of its own.
// DISASM: OpTypeArray %float %uint_7
// DISASM: OpTypeArray %float %uint_9
#include <metal_stdlib>
using namespace metal;
template <typename T, int K>
static T f(const thread T (&a)[K]) {
	float pad[K + 5] = { a[K - 1] };
	return pad[0];
}
template <uint K>
static float g(constant float (&a)[K]) {
	return a[K - 1] + float(sizeof(a));
}

kernel void k(device float* out [[buffer(0)]], constant float (&b [[buffer(1)]])[3]) {
	float two[2] = { 1.0f, 2.0f };
	float four[4] = { 1.0f, 2.0f, 3.0f, 4.0f };
	out[0] = f(two) + f(four) + g(b) + g<3>(b);
}
