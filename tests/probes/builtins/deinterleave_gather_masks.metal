// EXPECT: valid
// Gathering the even bits: one mask, then four steps, each shift with its mask.
// DISASM-MATCH: OpUConvert %uint %[0-9]+[^%]+%[0-9]+ = OpBitwiseAnd %uint %[0-9]+ %uint_1431655765[^0-9]
// DISASM-MATCH: OpShiftRightLogical %uint %[0-9]+ %uint_1(_[0-9]+)?[^_0-9%]+%[0-9]+ = OpBitwiseOr %uint %[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpBitwiseAnd %uint %[0-9]+ %uint_858993459[^0-9]
// DISASM-MATCH: OpShiftRightLogical %uint %[0-9]+ %uint_2(_[0-9]+)?[^_0-9%]+%[0-9]+ = OpBitwiseOr %uint %[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpBitwiseAnd %uint %[0-9]+ %uint_252645135[^0-9]
// DISASM-MATCH: OpShiftRightLogical %uint %[0-9]+ %uint_4(_[0-9]+)?[^_0-9%]+%[0-9]+ = OpBitwiseOr %uint %[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpBitwiseAnd %uint %[0-9]+ %uint_16711935[^0-9]
// DISASM-MATCH: OpShiftRightLogical %uint %[0-9]+ %uint_8(_[0-9]+)?[^_0-9%]+%[0-9]+ = OpBitwiseOr %uint %[0-9]+ %[0-9]+[^%]+%[0-9]+ = OpBitwiseAnd %uint %[0-9]+ %uint_65535[^0-9]
#include <metal_stdlib>
using namespace metal;
kernel void k(device uchar2* o [[buffer(0)]], device const ushort* s [[buffer(1)]]) { o[0] = deinterleave(s[0]); }
