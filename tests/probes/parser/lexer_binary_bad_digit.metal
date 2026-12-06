// EXPECT: error invalid digit in integer constant "0b12"
#include <metal_stdlib>
using namespace metal;
kernel void lexer_binary_bad_digit(device uint *o [[buffer(0)]]) {
    o[0] = 0b12;
}
