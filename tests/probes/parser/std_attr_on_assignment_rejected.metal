// EXPECT: error the attribute [[deprecated]] applies to a declaration here
// C++17: not an expression statement's attribute.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[deprecated]] o[0] = 1;
}
