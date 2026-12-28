// EXPECT: error the reference "r" is declared in the constant address space and bound to device memory
kernel void k(const device char* in [[buffer(0)]], device uint* out [[buffer(1)]]) {
	constant uint& r = *(const device uint*)in;
	out[0] = r;
}
