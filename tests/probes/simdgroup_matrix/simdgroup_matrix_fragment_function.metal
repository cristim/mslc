// EXPECT: valid
// Apple compiles the matrix functions in a fragment (and vertex) function too; nothing here is tied to a kernel.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], device float* a [[buffer(0)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, a + 64);
	return p;
}
