// EXPECT: error simdgroup_bfloat8x8 is not lowered
// Apple accepts simdgroup_bfloat8x8.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_bfloat8x8 m;
}
