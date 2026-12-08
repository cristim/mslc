// EXPECT: error alignof of this expression is not supported
#include <metal_stdlib>
using namespace metal;
kernel void lexer_alignof_expression_rejected(device uint *o [[buffer(0)]]) {
    o[0] = alignof(o[0] + 1);
}
