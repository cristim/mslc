// EXPECT: valid
// DISASM-NOT: GroupNonUniform
//
// A kernel with no simdgroup attribute declares no subgroup capability.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint gid [[thread_position_in_grid]]) { out[gid] = gid; }
