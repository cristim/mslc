// EXPECT: error a thread or threadgroup pointer, which is not lowered
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]])
{
	float a[2] = { 1.0f, 2.0f };
	thread float* p = &a[1];
	auto f = [p] { return p[0]; };
	out[0] = f();
}
