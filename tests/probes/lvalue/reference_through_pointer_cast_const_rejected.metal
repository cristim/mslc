// EXPECT: error the reference "r" is not const but is bound to constant memory or a const variable
kernel void k(const device char* in [[buffer(0)]]) {
	device uint& r = *(const device uint*)in;
	r = 1;
}
