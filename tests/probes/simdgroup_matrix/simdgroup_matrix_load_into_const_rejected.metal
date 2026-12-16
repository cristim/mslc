// EXPECT: error no matching function for call to "simdgroup_load"
// The destination is a non-const reference. Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	const simdgroup_float8x8 m(1.0f);
	simdgroup_load(m, a);
}
