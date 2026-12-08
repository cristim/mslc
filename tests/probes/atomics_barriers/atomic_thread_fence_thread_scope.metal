// EXPECT: valid
// A fence over one thread orders nothing (and Vulkan allows only Relaxed at Invocation scope): no barrier at all.
// DISASM-NOT: OpMemoryBarrier
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst, thread_scope_thread);
  atomic_thread_fence(mem_flags::mem_device_and_threadgroup, memory_order_seq_cst, thread_scope_thread);
  o[t] = 1.0;
}
