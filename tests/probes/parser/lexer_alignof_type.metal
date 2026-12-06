// EXPECT: valid
// DISASM: OpConstant %ulong 16
// DISASM: OpConstant %ulong 4
// DISASM: OpConstant %ulong 8
#include <metal_stdlib>
using namespace metal;
struct S { half h; float4 v; };
kernel void lexer_alignof_type(device ulong *o [[buffer(0)]]) {
    o[0] = alignof(float3);
    o[1] = alignof(half2);
    o[2] = alignof(device float *);
    o[3] = alignof(S);
    float a[3];
    o[4] = alignof(a);
}
