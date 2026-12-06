// EXPECT: error unexpected character
#include <metal_stdlib>
using namespace metal;
kernel void lexer_separator_at_end(device uint *o [[buffer(0)]]) {
    o[0] = 1'u;
}
