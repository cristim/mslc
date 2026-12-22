// EXPECT: error a pointer that is not const, by copy
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], device float* other [[buffer(1)]])
{
	device float* p = other;
	auto f = [p] { return p[0]; };
	(p)++;
	out[0] = f();
}
