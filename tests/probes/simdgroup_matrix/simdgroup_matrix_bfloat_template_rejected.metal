// EXPECT: error simdgroup_matrix of bfloat is not lowered: mslc has no bfloat
// Apple accepts simdgroup_matrix<bfloat, 8, 8>.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_matrix<bfloat, 8, 8> m;
}
