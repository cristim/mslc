// EXPECT: error mslc converts no struct to another
// Apple: no viable conversion from simdgroup_matrix<float> to simdgroup_matrix<half>.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m(1.0f);
	simdgroup_half8x8 n = m;
}
