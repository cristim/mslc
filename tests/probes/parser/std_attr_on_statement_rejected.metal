// EXPECT: error the attribute [[maybe_unused]] applies to a declaration here
// C++17: not a statement's attribute.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
	[[maybe_unused]] return;
}
