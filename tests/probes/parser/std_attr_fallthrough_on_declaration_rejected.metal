// EXPECT: error after a [[fallthrough]] attribute
// C++17 [dcl.attr.fallthrough]/1: a null statement only.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[fallthrough]] uint x = 1; o[0] = x;
}
