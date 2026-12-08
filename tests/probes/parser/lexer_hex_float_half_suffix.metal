// EXPECT: valid
// DISASM: OpConstant %half 0x1.8p+1
#include <metal_stdlib>
using namespace metal;
kernel void lexer_hex_float_half_suffix(device half *o [[buffer(0)]]) {
    o[0] = 0x1.8p1h;
}
