// EXPECT: valid
// DISASM: OpControlBarrier
// <metal_compute> holds threadgroup_barrier, which <metal_stdlib> already has built in.
#include <metal_compute>
using namespace metal;
kernel void metal_compute_include_accepted(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ threadgroup_barrier(mem_flags::mem_none); out[i] = i; }
