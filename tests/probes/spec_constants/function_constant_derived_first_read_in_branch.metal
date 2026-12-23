// EXPECT: valid
//
// The first read of a computed constant is in an arm of a ?: that branches: the arm's blocks are still the ones
// its OpPhi names.
constant float s [[function_constant(0)]];
constant float t = s * 2.0f;
kernel void k(device float* out [[buffer(0)]], const device int* n [[buffer(1)]]) {
	out[0] = n[0] > 0 ? out[n[0]] + t : 1.0f;
}
