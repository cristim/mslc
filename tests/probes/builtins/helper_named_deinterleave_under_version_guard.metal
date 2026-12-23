// EXPECT: valid
// A file's fallback for compilers before 4.1 is what runs.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
#if __METAL_VERSION__ < 410
uint2 deinterleave(uint a) { return uint2(a & 0xffffu, a >> 16); }
#endif
kernel void k(device uint* o [[buffer(0)]]) { o[0] = deinterleave(o[1]).x; }
