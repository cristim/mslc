// EXPECT: valid
// DISASM: OpConstant %uint 1234567
// DISASM: OpConstant %float 10.5
// DISASM: OpConstant %uint 255
#include <metal_stdlib>
using namespace metal;
kernel void lexer_digit_separator(device uint *o [[buffer(0)]], device float *f [[buffer(1)]]) {
    o[0] = 1'234'567u;
    f[0] = 1'0.5'0f;
    o[1] = 0b1111'1111u;
    o[2] = 0xF'Fu;
}
