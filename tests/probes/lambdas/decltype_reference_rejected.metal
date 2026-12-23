// EXPECT: error decltype(x) is lowered only for a local or a parameter declared with a value type
//
// x is a reference, so "y" would be one too. C++ takes this; a copy would leave x unchanged.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
	auto f = [](thread auto &x) { decltype(x) y = x; y += 1u; };
	uint a = 1;
	f(a);
	o[0] = a;
}
