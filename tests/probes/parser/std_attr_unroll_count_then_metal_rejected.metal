// EXPECT: error expected , or ] after the attribute [[unroll]]
// A hint ends at its argument.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[unroll(4) buffer(1)]] for (uint i = 0; i < 2; ++i) {}
	o[0] = 1;
}
