// EXPECT: valid
// DISASM: OpConstant %uint 77
#include <metal_stdlib>
using namespace metal;
#if 1'0 == 10 && 0b1'1 == 3 && 0x1'0 == 16
kernel void pp_if_digit_separator(device uint *o [[buffer(0)]]) { o[0] = 77u; }
#else
#error digit separator in #if
#endif
