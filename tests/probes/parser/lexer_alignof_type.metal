// EXPECT: valid
// DISASM: OpConstant %ulong 8
// DISASM: OpConstant %ulong 2
// DISASM: OpConstant %ulong 4
// DISASM: OpConstant %ulong 16
// DISASM-NOT: OpConstant %ulong 6
// DISASM-NOT: OpConstant %ulong 12
#include <metal_stdlib>
using namespace metal;
struct Wide { half h; ulong u; };
kernel void lexer_alignof_type(device ulong *o [[buffer(0)]]) {
    o[0] = alignof(Wide);               // 8, where its size is 16
    o[1] = alignof(half[3]);            // 2, where its size is 6
    o[2] = alignof(packed_float3);      // 4, where its size is 12
    o[3] = alignof(float3);             // 16
}
