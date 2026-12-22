// EXPECT valid. The division must stay behind the condition: OpSDiv in a branch, not before an OpSelect.
#include <metal_stdlib>
using namespace metal;
constant int2 n [[function_constant(0)]];
constant int2 q = int2(7) / n;
kernel void k(device int* out [[buffer(0)]]) { out[0] = n.x != 0 ? q.x : 1; }
