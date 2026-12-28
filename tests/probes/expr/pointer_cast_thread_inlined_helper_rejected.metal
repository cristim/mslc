// EXPECT: error in "low": a cast to a pointer is lowered in the device and constant address spaces only
// A call that is written through is inlined.
static thread float& low(thread float& x, ulong a) { *(thread float*)a = 1; return x; }
kernel void k(device float* o [[buffer(0)]], constant ulong& a [[buffer(1)]]) {
	float f = 1;
	low(f, a) = 4;
	o[0] = f;
}
