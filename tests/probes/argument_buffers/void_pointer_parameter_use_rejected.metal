// EXPECT: error the void pointer "p" is only lowered as the operand of a pointer cast
kernel void k(device void* p [[buffer(0)]], device uint* out [[buffer(1)]]) {
	out[0] = ((device uint*)p)[1];
	device uchar* bytes = p;
	bytes[0] = 1;
}
