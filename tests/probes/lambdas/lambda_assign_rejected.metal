// EXPECT: error a lambda cannot be assigned
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]])
{
	float a = 1.0f;
	auto f = [a] { return a; };
	auto g = f;
	g = f;
	out[0] = g();
}
