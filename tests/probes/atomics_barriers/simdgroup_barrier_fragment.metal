// EXPECT: valid
// MSL 6.10: a fragment function may call it. Subgroup execution and memory scope, buffers (64).
// DISASM-MATCH: OpControlBarrier %uint_3(_[0-9]+)? %uint_3(_[0-9]+)? %uint_72(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
fragment float4 f(device float* o [[buffer(0)]]) {
  o[0] = 1.0;
  simdgroup_barrier(mem_flags::mem_device);
  return float4(o[0]);
}
