// EXPECT valid: n converts to bfloat before the operator, so OpConvertSToF is followed by the rounding (OpIAdd 32767) before OpFMul and OpFOrdEqual; a=3,n=257 gives 768, a=256,n=257 compares equal
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat* o [[buffer(0)]], device const bfloat* a [[buffer(1)]], device const int* n [[buffer(2)]], device uint* e [[buffer(3)]]) {
    o[0] = a[0] * n[0];
    e[0] = a[1] == n[0];
}
