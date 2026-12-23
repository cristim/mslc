// EXPECT: error NOPE
// The count is a constant expression.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[unroll(NOPE)]] for (uint i = 0; i < 2; ++i) {}
	o[0] = 1;
}
