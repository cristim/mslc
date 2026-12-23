// EXPECT: error argument 0 of the call to "(lambda 1)" is const
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* out [[buffer(0)]])
{
	int n = 1;
	const auto f = [n]() mutable { return ++n; };
	out[0] = f();
}
