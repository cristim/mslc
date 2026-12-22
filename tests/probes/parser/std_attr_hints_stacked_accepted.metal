// EXPECT: valid
// A loop may follow two hint lists.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[unroll]] [[likely]] for (uint i = 0; i < 2; ++i) {}
	o[0] = 1;
}
