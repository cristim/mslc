// EXPECT: valid
// DISASM: OpConstant %ulong 1
// DISASM: OpConstant %ulong 4
#include <metal_stdlib>
using namespace metal;
kernel void lexer_char_literal_is_char(device ulong *o [[buffer(0)]]) {
    o[0] = sizeof('a');       // 1: a char
    o[1] = sizeof('a' + 1);   // 4: promoted to int
}
