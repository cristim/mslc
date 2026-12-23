// EXPECT: error the attribute [[likely]] applies to a statement
// A hint is a statement's, not a declaration's.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[likely]] uint x = 1; o[0] = x;
}
