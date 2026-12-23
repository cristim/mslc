// EXPECT: error [[unroll]] takes a positive integer constant
// The count is not optional between parentheses.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[unroll()]] for (uint i = 0; i < 2; ++i) {}
	o[0] = 1;
}
