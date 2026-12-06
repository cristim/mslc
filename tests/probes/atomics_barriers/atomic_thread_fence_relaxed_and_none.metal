// EXPECT: valid
// A relaxed fence orders nothing, and mem_none names no memory: neither emits a barrier.
// DISASM-NOT: OpMemoryBarrier
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_relaxed);
  atomic_thread_fence(mem_flags::mem_none, memory_order_seq_cst, thread_scope_device);
  o[t] = 1.0;
}
