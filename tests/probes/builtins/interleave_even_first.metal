// EXPECT: valid
// Element 0 gives the even bits and element 1 the odd ones: element 0 is spread first, element 1 second, and
// the second spread is the one shifted up by one into the result.
// DISASM-CAPTURE: OpCompositeExtract %ushort %[0-9]+ 0[^%]+(%[0-9]+) = OpUConvert %uint %
// DISASM-CAPTURE: OpCompositeExtract %ushort %[0-9]+ 1[^%]+(%[0-9]+) = OpUConvert %uint %
// DISASM-CAPTURE: OpShiftLeftLogical %uint (%[0-9]+) %uint_1[_0-9]*[^%]+%[0-9]+ = OpBitwiseOr %uint %[0-9]+ %[0-9]+[^=]+= OpAccessChain
// DISASM-MATCH-CAPTURED: OpShiftLeftLogical %uint $1 %uint_8.*OpShiftLeftLogical %uint $2 %uint_8.*$3 = OpBitwiseAnd %uint
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], device const ushort2* v [[buffer(1)]]) { o[0] = interleave(v[0]); }
