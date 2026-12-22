// EXPECT: valid
// DISASM-MATCH: = OpIsNan %bool
// DISASM-MATCH: = OpConvertFToS %int %float_1_5[^ _0-9a-zA-Z]
// DISASM-MATCH: = OpConvertFToS %int %half_0x1_8p_0[^ _0-9a-zA-Z]
// DISASM-NO-MATCH: OpConvertF[A-Za-z]+ %int %float_0x1
//
// MSL 8.6: a NaN converts to 0. A constant that is a number converts as it is; a constant NaN is
// still replaced by zero, so no undefined result is produced.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* out [[buffer(0)]])
{
    out[0] = int(1.5f);
    out[1] = int(NAN);
    out[2] = int(1.5h);
}
