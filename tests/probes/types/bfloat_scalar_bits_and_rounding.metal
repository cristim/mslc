// EXPECT: valid
// MSL 2.1, 2.24: a bfloat is 16 bits, the upper half of a float. It widens by a shift and narrows by rounding the
// float's bits to nearest even, a NaN staying a NaN; no bfloat16 extension or float16 capability is declared.
// DISASM: OpTypeStruct %ushort
// DISASM: ArrayStride 2
// DISASM-MATCH: OpShiftLeftLogical %uint %\w+ %uint_16
// DISASM-MATCH: OpBitcast %float
// DISASM-MATCH: OpIAdd %uint %\w+ %uint_32767
// DISASM-MATCH: OpUGreaterThan %bool %\w+ %uint_2139095040
// DISASM-MATCH: OpBitwiseOr %uint %\w+ %uint_64
// DISASM-MATCH: OpConstant %ushort 16320
// DISASM-MATCH: OpConstant %ushort 32639
// DISASM-NOT: Float16
// DISASM-NOT: SPV_KHR_bfloat16
#include <metal_stdlib>
kernel void k(device bfloat* o [[buffer(0)]], device const bfloat* a [[buffer(1)]], device const float* f [[buffer(2)]],
    uint g [[thread_position_in_grid]]) {
    bfloat x = a[g];
    o[g] = x * 1.5bf + bfloat(f[g]);
    o[g + 1] = MAXBFLOAT;
    o[g + 2] = a[g + 1];
}
