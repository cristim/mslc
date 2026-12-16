// EXPECT: valid
// DISASM-NOT: OpCapability Float16
// DISASM-NOT: OpGroupNonUniform
// DISASM: OpCapability GroupNonUniform
// DISASM: OpCapability Int64
// simdgroup_float8x8 with simdgroup_load and simdgroup_store: every thread holds the whole matrix, so no subgroup
// operation and no half type is needed; the stride and origin need Int64, and reading the subgroup size GroupNonUniform.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, o);
}
