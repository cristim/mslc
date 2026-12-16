// EXPECT: error invalid size for 'simdgroup_matrix'
// Apple: static_assert, invalid size for 'simdgroup_matrix'. Only 8x8 exists.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_matrix<float, 8, 4> m;
}
