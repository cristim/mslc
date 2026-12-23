// EXPECT: error reference type must have explicit address space qualifier
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	uint a = 1;
	auto f = [](auto &x) { x += 1; };
	f(a);
	o[0] = a;
}
