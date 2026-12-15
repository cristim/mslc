// EXPECT: valid
// DISASM-MATCH: OpControlBarrier %uint_3.*OpControlBarrier %uint_2.*OpLoopMerge.*OpLoopMerge.*OpControlBarrier %uint_3.*OpControlBarrier %uint_2
// DISASM-MATCH: OpUGreaterThanEqual %bool %[0-9]+ %uint_32
// DISASM: BuiltIn SubgroupSize
// DISASM-CAPTURE: OpLoad %ulong (%[0-9]+)[^M]*OpIMul %ulong %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %ulong (%[0-9]+)[^%A-Za-z]*%[0-9]+ = OpIAdd %ulong
// DISASM-MATCH-CAPTURED: OpCompositeExtract %ulong %[0-9]+ 1[^%A-Za-z]*%[0-9]+ = OpLoad %bool %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %ulong $2[^%A-Za-z]*%[0-9]+ = OpLoad %ulong $1[^%A-Za-z]*%[0-9]+ = OpSelect %ulong
// DISASM-MATCH-CAPTURED: OpCompositeExtract %ulong %[0-9]+ 0[^%A-Za-z]*%[0-9]+ = OpIAdd %ulong %[0-9]+ %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %bool %[0-9]+[^%A-Za-z]*%[0-9]+ = OpLoad %ulong $1[^%A-Za-z]*%[0-9]+ = OpLoad %ulong $2[^%A-Za-z]*%[0-9]+ = OpSelect %ulong
// The shape of simdgroup_load: element r * 8 + c comes from (origin.y + (transpose ? c : r)) * elements_per_row +
// origin.x + (transpose ? r : c), between two barriers, each at Subgroup scope when the subgroup holds 32 threads and
// at Workgroup scope otherwise. The values are compared with Apple by tests/diffcheck.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m;
	simdgroup_load(m, a, 16, ulong2(2, 1), a[0] > 0);
}
