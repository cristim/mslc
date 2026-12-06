// EXPECT: valid
// A seq_cst fence is OpMemoryBarrier with AcquireRelease (Vulkan has no SequentiallyConsistent) over
// the memory the flags name, at the thread_scope given; the scope defaults to device. thread_scope_thread orders nothing and emits nothing.
// DISASM: OpMemoryBarrier %uint_1 %uint_72
// DISASM: OpMemoryBarrier %uint_2 %uint_264
// DISASM: OpMemoryBarrier %uint_3 %uint_2056
// DISASM-NOT: OpMemoryBarrier %uint_4
// DISASM: OpMemoryBarrier %uint_1_0 %uint_328
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst, thread_scope_device);
  atomic_thread_fence(mem_flags::mem_threadgroup, memory_order_seq_cst, thread_scope_threadgroup);
  atomic_thread_fence(mem_flags::mem_texture, memory_order_seq_cst, thread_scope_simdgroup);
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst, thread_scope_thread);
  atomic_thread_fence(mem_flags::mem_device_and_threadgroup, memory_order_seq_cst);
  o[t] = 1.0;
}
