// EXPECT: error the attribute [[nodiscard]] does not apply here
// C++17 [dcl.attr.nodiscard]/1.
#include <metal_stdlib>
using namespace metal;

struct A { uint a [[nodiscard]]; };
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
}
