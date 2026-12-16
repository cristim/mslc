// EXPECT: valid
// DISASM-NOT: OpControlBarrier
// DISASM-NOT: SubgroupSize
// Apple compiles a matrix load and store in a fragment (and vertex) function. SPIR-V has a control barrier in compute
// only, so none is emitted here and the invocations are not ordered against each other.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], device float* a [[buffer(0)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, a + 64);
	return p;
}
