// EXPECT: error as its capture default "&" already does
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]])
{
	float a = 1.0f;
	auto f = [&, &a] { return a; };
	out[0] = f();
}
