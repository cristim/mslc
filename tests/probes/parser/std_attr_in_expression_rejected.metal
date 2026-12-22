// EXPECT: error the attribute [[maybe_unused]] does not apply here
// No attribute stands on an expression.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = [[maybe_unused]] 1;
}
