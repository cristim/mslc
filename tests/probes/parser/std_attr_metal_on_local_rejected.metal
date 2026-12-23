// EXPECT: error the attribute "buffer" cannot be written here
// A Metal attribute means nothing on a local.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	[[maybe_unused]] uint x [[buffer(1)]] = 1; o[0] = x;
}
