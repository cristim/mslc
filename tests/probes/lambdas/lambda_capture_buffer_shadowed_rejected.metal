// EXPECT: error is called where that name is another variable
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], device float* other [[buffer(1)]])
{
	auto f = [=] { out[0] = 1.0f; };
	{ device float* out = other; out[1] = 2.0f; f(); }
}
