// EXPECT: valid
// interleave is Metal 4.1 and __METAL_VERSION__ is 400: the file's own helper is called, even with a library
// overload's parameters.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
uint interleave(ushort a, ushort b) { return uint(a) | (uint(b) << 16); }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = interleave(ushort(o[1]), ushort(o[2])); }
