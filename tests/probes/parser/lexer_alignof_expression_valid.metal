// EXPECT: valid
// DISASM: OpConstant %ulong 4
// alignof of an expression that is not a declared name is the alignment of its type (a uint here), as in Apple.
#include <metal_stdlib>
using namespace metal;
kernel void lexer_alignof_expression_valid(device uint *o [[buffer(0)]]) {
    o[0] = alignof(o[0] + 1);
}
