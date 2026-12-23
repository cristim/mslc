// EXPECT: error reference type must have explicit address space qualifier
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	auto f = [](auto &&x) { return x; };
	o[0] = f(1u);
}
