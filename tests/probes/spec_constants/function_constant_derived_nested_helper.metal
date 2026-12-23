// EXPECT: valid
//
// A computed constant read by the kernel, then by a helper emitted inside the kernel's body to deduce its
// return type, then by the kernel again: each function evaluates its own.
constant float s [[function_constant(0)]];
constant float t = s * 2.0f;
static auto h(float x) { return x + t; }
kernel void k(device float* out [[buffer(0)]]) {
	out[0] = t;
	out[1] = h(1.0f);
	out[2] = t;
}
