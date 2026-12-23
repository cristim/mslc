// EXPECT: error init-capture "q" of a pointer, texture or sampler is not lowered
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], device float* other [[buffer(1)]])
{
	device float* q = out;
	auto f = [q = other] { return q[0]; };
	out[1] = f() + q[1];
}
