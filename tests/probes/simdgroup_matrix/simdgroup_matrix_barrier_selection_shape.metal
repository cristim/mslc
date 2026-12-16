// EXPECT: valid
// DISASM-CAPTURE: OpUGreaterThanEqual %bool %[0-9]+ %uint_32[_0-9]*[^%A-Za-z]*OpSelectionMerge %[0-9]+ None[^%A-Za-z]*OpBranchConditional %[0-9]+ (%[0-9]+) (%[0-9]+)
// DISASM-MATCH-CAPTURED: $1 = OpLabel[^%A-Za-z]*OpControlBarrier %uint_3[_0-9]* %uint_3[_0-9]* %uint_72
// DISASM-MATCH-CAPTURED: $2 = OpLabel[^%A-Za-z]*OpControlBarrier %uint_2[_0-9]* %uint_1[_0-9]* %uint_72
// Which barrier a store takes: the Subgroup one (subgroup memory scope) when SubgroupSize >= 32 is true, the Workgroup
// one over device memory when it is false.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
	simdgroup_store(m, o);
}
