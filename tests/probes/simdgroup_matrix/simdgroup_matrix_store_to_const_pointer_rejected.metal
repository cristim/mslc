// EXPECT: error no matching function for call to "simdgroup_store"
// Apple: no matching function.
#include <metal_stdlib>
using namespace metal;
kernel void k(const device float* c [[buffer(0)]]) {
	simdgroup_float8x8 m(1.0f);
	simdgroup_store(m, c);
}
