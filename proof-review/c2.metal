// EXPECT valid with -V: a derived constant that branches, read in for and while conditions. OpLoopMerge must be in the loop header.
#include <metal_stdlib>
using namespace metal;
constant float2 v [[function_constant(0)]];
constant float lim = is_function_constant_defined(v) ? v[0] : 3.0f;
kernel void k(device float* out [[buffer(0)]]) {
	float s = 0;
	for (float i = 0; i < lim; i += 1.0f) { s += i; }
	while (s < lim) { s += 1.0f; }
	do { s += 1.0f; } while (s < lim);
	out[0] = s;
}
