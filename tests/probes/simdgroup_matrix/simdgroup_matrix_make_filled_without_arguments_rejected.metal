// EXPECT: error "make_filled_simdgroup_matrix" is not a builtin mslc recognises
// The element type and size cannot be deduced: Apple, no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m = make_filled_simdgroup_matrix(2.0f);
}
