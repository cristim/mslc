// EXPECT: valid
// DISASM: OpGroupNonUniformIAdd
// <metal_simdgroup> holds the simd_* functions, which <metal_stdlib> already has built in.
#include <metal_simdgroup>
using namespace metal;
kernel void metal_simdgroup_include_accepted(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = simd_sum(i); }
