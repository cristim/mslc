// EXPECT: error invalid numeric literal "0x1.8"
#include <metal_stdlib>
using namespace metal;
kernel void lexer_hex_float_no_exponent(device float *o [[buffer(0)]]) {
    o[0] = 0x1.8;
}
