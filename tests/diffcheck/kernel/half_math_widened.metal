// asinh, acosh, atanh and tanh of a half, and pow and atan2 of a half beside an int, which Apple forms in
// float and narrows (asinh(3000h) is 8.70, not inf; atanh(1e-4h) is 1e-4, not 0; pow(7.5h, 2) is 56.25).
// RUN: grid=64 local=8 seed=1 cases=3
// DIFFCHECK-ULP: asinh_h 16
// DIFFCHECK-ULP: acosh_h 16
// DIFFCHECK-ULP: atanh_h 16
// DIFFCHECK-ULP: atanh_small 16
// DIFFCHECK-ULP: tanh_h 16
// DIFFCHECK-ULP: tanh_small 16
// DIFFCHECK-ULP: atan2_hi 16
// DIFFCHECK-ULP: pow_hi 16
// DIFFCHECK-ULP: pow_h3 16
#include <metal_stdlib>
using namespace metal;
kernel void k(device const half* a [[buffer(0)]], device const int* n [[buffer(1)]],
	device half* asinh_h [[buffer(2)]], device half* acosh_h [[buffer(3)]], device half* atanh_h [[buffer(4)]],
	device half* tanh_h [[buffer(5)]], device half* atanh_small [[buffer(6)]], device half* tanh_small [[buffer(7)]],
	device half* atan2_hi [[buffer(8)]], device half* pow_hi [[buffer(9)]], device half* pow_h3 [[buffer(10)]],
	uint i [[thread_position_in_grid]]) {
	half x = a[i];
	half t = clamp(x, half(-0.999h), half(0.999h));
	half small = clamp(x, half(-0.25h), half(0.25h)) * 0.0004h;
	int e = (n[i] & 3) + 1;
	asinh_h[i] = asinh(x);
	acosh_h[i] = acosh(abs(x) + 1.0h);
	atanh_h[i] = atanh(t);
	tanh_h[i] = tanh(x);
	atanh_small[i] = atanh(small);
	tanh_small[i] = tanh(small);
	atan2_hi[i] = atan2(x, e);
	pow_hi[i] = pow(clamp(abs(x), half(0.5h), half(8.0h)), e);
	pow_h3[i] = pow(half3(clamp(abs(x), half(0.5h), half(8.0h))), e).y;
}
