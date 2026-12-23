// EXPECT: error the attribute [[unroll]] applies to a loop
// An unroll hint stands on a loop.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[unroll]] o[0] = 1;
}
