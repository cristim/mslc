// EXPECT: valid
// Apple takes the order and scope under metal:: and enum qualification.
// DISASM: OpMemoryBarrier %uint_2 %uint_72
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  metal::atomic_thread_fence(metal::mem_flags::mem_device, metal::memory_order::memory_order_seq_cst,
    metal::thread_scope::thread_scope_threadgroup);
  o[t] = 1.0;
}
