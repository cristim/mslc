// EXPECT: valid
// Refs #535. A condition declaration whose type ends in ">>" has a scope of its own.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]]) {
	int x = 5;
	if (conditional_t<true, int, vec<float, 2>> x = o[1]) {
		o[0] = x;
	}
	o[2] = x;
}
