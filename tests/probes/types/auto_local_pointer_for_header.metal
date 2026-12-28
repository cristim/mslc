// EXPECT: valid
kernel void k(device float* o [[buffer(0)]], constant uint& n [[buffer(1)]]) {
	for (device auto* p = o + 1; p != o + n; ++p) {
		*p = 2.0f;
	}
}
