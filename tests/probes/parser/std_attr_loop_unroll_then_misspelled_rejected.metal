// EXPECT: error expected , or ] after the attribute [[clang::loop_unroll]]
// A hint ends at its argument.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[clang::loop_unroll(full) bufer(1)]] for (uint i = 0; i < 2; ++i) {}
	o[0] = 1;
}
