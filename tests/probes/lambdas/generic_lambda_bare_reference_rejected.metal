// EXPECT: error reference type must have explicit address space qualifier
//
// Apple refuses "auto &", "const auto &" and "auto &&" parameters without an address space.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	uint a = 1;
	auto f = [](uint n, const auto &x) { return x + n; };
	o[0] = f(1u, a);
}
