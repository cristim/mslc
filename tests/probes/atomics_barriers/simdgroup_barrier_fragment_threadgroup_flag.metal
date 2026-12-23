// EXPECT: valid
// A fragment has no threadgroup memory, and Vulkan has no WorkgroupMemory there: execution only.
// DISASM-MATCH: OpControlBarrier %uint_3(_[0-9]+)? %uint_3(_[0-9]+)? %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
fragment float4 f(device float* o [[buffer(0)]]) {
  simdgroup_barrier(mem_flags::mem_threadgroup);
  return float4(o[0]);
}
