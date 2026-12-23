// EXPECT: error [[likely]] takes no argument
// C++20 [dcl.attr.likelihood]: no argument.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[likely(buffer(1))]] o[1] = 1;
	o[0] = 1;
}
