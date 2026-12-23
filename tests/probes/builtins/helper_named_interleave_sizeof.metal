// EXPECT: valid
// sizeof reads the helper's return type: 4, not the builtin's 8.
// DISASM: %ulong_4
#include <metal_stdlib>
using namespace metal;
uint interleave(uint a, uint b) { return a | b; }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = sizeof(interleave(o[1], o[2])); }
