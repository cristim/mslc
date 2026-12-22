// EXPECT: error also matches the standard library's "interleave"
// The helper has a library overload's parameters, so the call is ambiguous.
#include <metal_stdlib>
using namespace metal;
uint interleave(ushort a, ushort b) { return 1u; }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = interleave(ushort(1), ushort(2)); }
