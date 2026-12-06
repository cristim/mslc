// EXPECT: valid
// The two-argument form uses thread_scope_device.
// DISASM: OpMemoryBarrier %uint_1 %uint_72
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  atomic_thread_fence(mem_flags::mem_device, memory_order_seq_cst);
  o[t] = 1.0;
}
