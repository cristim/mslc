// EXPECT: error no matching function for call to "simdgroup_load"
// A float matrix loads from float memory only. Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_half8x8 m;
	simdgroup_load(m, a);
}
