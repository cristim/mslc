// EXPECT: valid
// The vector's first element gathers the value's own even bits, its second those of the value shifted down by one.
// DISASM-CAPTURE: (%[0-9]+) = OpUConvert %uint %
// DISASM-CAPTURE: OpCompositeConstruct %v2uchar (%[0-9]+) (%[0-9]+)
// DISASM-MATCH-CAPTURED: $2 = OpUConvert %uchar.*OpShiftRightLogical %uint $1 %uint_1(_[0-9]+)?[^0-9].*$3 = OpUConvert %uchar
#include <metal_stdlib>
using namespace metal;
kernel void k(device uchar2* o [[buffer(0)]], device const ushort* s [[buffer(1)]]) { o[0] = deinterleave(s[0]); }
