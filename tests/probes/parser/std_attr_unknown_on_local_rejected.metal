// EXPECT: error the attribute "frobnicate" cannot be written here
// An unknown attribute is not dropped.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[frobnicate]] uint x = 1; o[0] = x;
}
