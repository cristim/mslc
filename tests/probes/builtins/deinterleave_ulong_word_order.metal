// EXPECT: valid
// Word 0 gathers into the low 16 bits of each element and word 1 into the high 16, for the even bits and then
// for the odd ones.
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %uint %[0-9]+ 0
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %uint %[0-9]+ 1
// DISASM-MATCH-CAPTURED: OpBitwiseAnd %uint $1 %uint_1431655765.*OpBitwiseAnd %uint $2 %uint_1431655765[_0-9]*[^_0-9].*OpShiftLeftLogical %uint %[0-9]+ %uint_16[^0-9]
// DISASM-MATCH-CAPTURED: OpShiftRightLogical %uint $1 %uint_1[_0-9]*[^_0-9].*OpShiftRightLogical %uint $2 %uint_1[_0-9]*[^_0-9].*OpCompositeConstruct %v2uint
// DISASM-CAPTURE: OpCompositeConstruct %v2uint (%[0-9]+) (%[0-9]+)
// DISASM-CAPTURE: (%[0-9]+) = OpBitwiseAnd %uint %[0-9]+ %uint_65535[_0-9]*[^_0-9]
// DISASM-MATCH-CAPTURED: $3 = OpBitwiseOr %uint $5 .*OpShiftRightLogical %uint $1 %uint_1[_0-9]*[^_0-9].*$4 = OpBitwiseOr %uint
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint2* o [[buffer(0)]], device const ulong* d [[buffer(1)]]) { o[0] = deinterleave(d[0]); }
