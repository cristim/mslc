// EXPECT: error the attribute [[nodiscard]] does not apply here
// C++17 [dcl.attr.nodiscard]/1.
#include <metal_stdlib>
using namespace metal;

uint h([[nodiscard]] uint x) { return x; }
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = h(1);
}
