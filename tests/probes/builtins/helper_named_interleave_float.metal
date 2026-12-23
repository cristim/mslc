// EXPECT: valid
// A helper beside the library's overloads that none of them matches is the file's own function.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
float interleave(float a, float b) { return a + b; }
kernel void k(device float* o [[buffer(0)]]) { o[0] = interleave(o[1], o[2]); }
