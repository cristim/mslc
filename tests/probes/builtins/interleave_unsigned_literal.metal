// EXPECT: valid
// A literal of the other operand's own type needs no conversion.
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device const uint* i [[buffer(1)]]) { o[0] = interleave(i[0], 5u); }
