// EXPECT: error the attribute [[nodiscard]] does not apply here
// C++17 [dcl.attr.nodiscard]/1: a function, class or enumeration only.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[nodiscard]] uint x = 1; o[0] = x;
}
