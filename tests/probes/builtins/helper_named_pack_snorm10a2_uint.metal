// EXPECT: valid
// A helper beside the library's overloads that none of them matches is the file's own function.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
uint pack_float_to_snorm10a2(uint a) { return a + 1u; }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = pack_float_to_snorm10a2(7u); }
