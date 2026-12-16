// EXPECT: error is const or in constant memory
// The destination is a non-const reference. Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	const simdgroup_float8x8 x(2.0f);
	simdgroup_multiply(x, x, x);
}
