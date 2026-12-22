// EXPECT: valid
// Each field is raised to the top of the word by 22, 12, 2 and 0 bits and brought down with its sign; the
// 2-bit one, whose largest value is 1, is the last component.
// DISASM-MATCH: OpShiftLeftLogical %uint %[0-9]+ %uint_22.*OpShiftLeftLogical %uint %[0-9]+ %uint_12.*OpShiftLeftLogical %uint %[0-9]+ %uint_2(_[0-9]+)?[^0-9].*NMax
// DISASM-CAPTURE: (%[0-9]+) = OpShiftRightArithmetic %int %[0-9]+ %uint_30
// DISASM-CAPTURE: OpCompositeConstruct %v4float %[0-9]+ %[0-9]+ %[0-9]+ (%[0-9]+)
// DISASM-MATCH-CAPTURED: $2 = OpExtInst %float %[0-9]+ NMax %[0-9]+ %float_n1
// DISASM-MATCH-CAPTURED: OpConvertSToF %float $1[^0-9].*NMax %[0-9]+ %float_n1.*OpCompositeConstruct %v4float
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* o [[buffer(0)]], device const uint* w [[buffer(1)]]) { o[0] = unpack_snorm10a2_to_float(w[0]); }
