// EXPECT: error no matching function for call to "simdgroup_load"
// A temporary does not bind the destination reference. Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_load(simdgroup_float8x8(1.0f), a);
}
