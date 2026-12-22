// EXPECT: valid
// Of the ulong's two words the first, the low one, interleaves the low halves and the second those shifted
// down by 16.
// DISASM-CAPTURE: OpCompositeConstruct %v2uint (%[0-9]+) (%[0-9]+)[^%]+%[0-9]+ = OpBitcast %ulong
// DISASM-MATCH-CAPTURED: $1 = OpBitwiseOr %uint.*OpShiftRightLogical %uint %[0-9]+ %uint_16[^0-9].*$2 = OpBitwiseOr %uint
// DISASM-MATCH: OpBitwiseAnd %uint %[0-9]+ %uint_65535[^0-9]
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(i[0], i[1]); }
