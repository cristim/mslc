// EXPECT: error in "low": a cast to a pointer is lowered in the device and constant address spaces only
static uint low(thread float* p) { return *(thread uint*)p; }
static uint through(thread float* p) { return low(p); }
kernel void k(device uint* o [[buffer(0)]]) {
	float x = 1.0f;
	o[0] = through(&x);
}
