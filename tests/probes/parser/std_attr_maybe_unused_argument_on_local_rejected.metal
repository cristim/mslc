// EXPECT: error [[maybe_unused]] takes no argument
// C++17 [dcl.attr.unused]/1.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[maybe_unused(1)]] uint x = 1; o[0] = x;
}
