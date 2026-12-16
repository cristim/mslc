// EXPECT: valid
// DISASM: OpEntryPoint
// Refs #341, #499: a constant's default that reads a type parameter is evaluated once that parameter
// is deduced (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, bool B = is_same<T, float>::value>
static float f(T x) {
	static_assert(B, "T is float");
	return B ? 1.0f : 2.0f;
}

kernel void k(device float* out [[buffer(0)]]) {
	out[0] = f(1.0f);
}
