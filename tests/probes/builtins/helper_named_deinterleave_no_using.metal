// EXPECT: valid
// Without "using namespace metal" the library's deinterleave is not visible beside the helper.
// DISASM: OpFunctionCall
#include <metal_stdlib>
uint deinterleave(uint a) { return a + 1u; }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = deinterleave(o[1]); }
