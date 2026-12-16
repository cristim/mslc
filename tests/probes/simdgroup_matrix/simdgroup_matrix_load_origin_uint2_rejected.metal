// EXPECT: error no matching function for call to "simdgroup_load"
// matrix_origin is a ulong2 and no vector converts to another. Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a, 16, uint2(8, 0));
}
