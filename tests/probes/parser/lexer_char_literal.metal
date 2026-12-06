// EXPECT: valid
// DISASM: OpConstant %char 97
// DISASM: OpConstant %char 66
// DISASM: OpConstant %char 10
// DISASM: OpConstant %char 39
// DISASM: OpConstant %char 92
#include <metal_stdlib>
using namespace metal;
#if 'a' != 97 || '\n' != 10
#error character literal in #if
#endif
kernel void lexer_char_literal(device char *o [[buffer(0)]]) {
    o[0] = 'a';
    o[1] = '\x42';
    o[2] = '\n';
    o[3] = '\'';
    o[4] = '\\';
}
