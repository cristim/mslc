// EXPECT: valid
// DISASM: OpConstant %float 24
// DISASM: OpConstant %float 0.5
// DISASM: OpConstant %float 8
#include <metal_stdlib>
using namespace metal;
kernel void lexer_hex_float(device float *o [[buffer(0)]]) {
    o[0] = 0x1.8p4f;
    o[1] = 0x1P-1;
    o[2] = 0x.8p4;
}
