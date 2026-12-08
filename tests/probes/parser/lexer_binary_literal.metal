// EXPECT: valid
// DISASM: OpConstant %uint 165
// DISASM: OpConstant %uint 3
#include <metal_stdlib>
using namespace metal;
kernel void lexer_binary_literal(device uint *o [[buffer(0)]]) {
    o[0] = 0b10100101u;
    o[1] = 0B11u;
}
