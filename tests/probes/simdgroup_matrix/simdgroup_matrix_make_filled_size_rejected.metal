// EXPECT: error invalid size for 'simdgroup_matrix'
// Apple makes the same static_assert for make_filled_simdgroup_matrix<float, 4, 4>.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	auto m = make_filled_simdgroup_matrix<float, 4, 4>(2.0f);
}
