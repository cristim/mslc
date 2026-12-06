// EXPECT: valid
// DISASM: OpConstant %int 97
// DISASM: OpConstant %int 66
// DISASM: OpConstant %int 10
// DISASM: OpConstant %int 39
// DISASM: OpConstant %int 92
#include <metal_stdlib>
using namespace metal;
#if 'a' != 97 || '\n' != 10
#error character literal in #if
#endif
kernel void lexer_char_literal(device int *o [[buffer(0)]]) {
    o[0] = 'a';
    o[1] = '\x42';
    o[2] = '\n';
    o[3] = '\'';
    o[4] = '\\';
}
