// EXPECT: error takes no thread_scope_threadgroup in a fragment function
// A fragment has no threadgroup.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(device float* o [[buffer(0)]]) {
  simdgroup_barrier(mem_flags::mem_device, memory_order_seq_cst, thread_scope_threadgroup);
  return float4(o[0]);
}
