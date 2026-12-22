// EXPECT: valid
// MSL 6.16.3: an acquire, release or acq_rel fence (Metal 4.1) is that order over the memory the flags name.
// DISASM: OpMemoryBarrier %uint_1 %uint_66
// DISASM: OpMemoryBarrier %uint_2 %uint_260
// DISASM: OpMemoryBarrier %uint_1 %uint_328
#include <metal_stdlib>
using namespace metal;
kernel void atomic_thread_fence_orders(device float* o [[buffer(0)]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_acquire);
  atomic_thread_fence(mem_flags::mem_threadgroup, memory_order_release, thread_scope_threadgroup);
  atomic_thread_fence(mem_flags::mem_device | mem_flags::mem_threadgroup, memory_order_acq_rel);
  o[0] = 1.0;
}
