// EXPECT: valid
// DISASM: OpConstant %ulong 2
// DISASM-NOT: OpConstant %ulong 6
#include <metal_stdlib>
using namespace metal;
kernel void lexer_alignof_object(device ulong *o [[buffer(0)]]) {
    half a[3];
    o[0] = alignof(a);
}
