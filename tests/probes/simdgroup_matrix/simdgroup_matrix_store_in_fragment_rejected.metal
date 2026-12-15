// EXPECT: error threadgroup_barrier is only supported in a kernel function
// Apple compiles simdgroup_store in a fragment function. Here a store waits at a threadgroup barrier, which only
// a kernel has.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], device float* a [[buffer(0)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, a + 64);
	return p;
}
