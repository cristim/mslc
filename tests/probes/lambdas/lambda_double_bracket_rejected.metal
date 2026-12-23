// EXPECT: error starts an attribute
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]])
{
	float a[2] = { 1.0f, 2.0f };
	out[0] = a[[](int x) { return x; }(1)];
}
