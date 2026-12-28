// EXPECT: error a cast to a pointer is lowered in the device and constant address spaces only
static uint low() {
	auto bits = [](float x) { return *(thread uint*)&x; };
	return bits(1.0f);
}
kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
