// EXPECT: error invalid element type 'int' for 'simdgroup_matrix'
// Apple: static_assert, invalid element type 'T' for 'simdgroup_matrix'.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_matrix<int, 8, 8> m;
}
